// خدمة الذكاء الاصطناعي — ثلاثة مزودين مجانيين مع تدوير تلقائي للمفاتيح
// ومولّد مخطط دون اتصال كملاذ أخير، حتى يبقى الذكاء بلا حدود.
// لا يوجد أي مفتاح API في الكود: المفاتيح يدخلها عبدو في الإعدادات وتُحفظ
// محلياً في shared_preferences فقط.
import 'dart:async';
import 'dart:convert';

import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'tools_data.dart';

/// شريحة مولّدة واحدة (بعد تحليل رد الذكاء).
class GeneratedSlide {
  final String title;
  final List<String> points;
  final String layout;
  final String visual;
  final String designTip;
  final String speakerNote;

  const GeneratedSlide({
    required this.title,
    required this.points,
    required this.layout,
    required this.visual,
    required this.designTip,
    required this.speakerNote,
  });

  String toFormattedText(int number) {
    final buffer = StringBuffer();
    buffer.writeln('الشريحة $number: $title');
    buffer.writeln('التخطيط المقترح: $layout');
    for (final p in points) {
      buffer.writeln('• $p');
    }
    buffer.writeln('المحتوى البصري: $visual');
    buffer.writeln('نصيحة تصميم: $designTip');
    if (speakerNote.isNotEmpty) {
      buffer.writeln('ملاحظات المتحدث: $speakerNote');
    }
    return buffer.toString();
  }
}

/// مزودو الذكاء المجانيون.
enum AiProvider { gemini, groq, openRouter }

extension AiProviderInfo on AiProvider {
  String get id {
    switch (this) {
      case AiProvider.gemini:
        return 'gemini';
      case AiProvider.groq:
        return 'groq';
      case AiProvider.openRouter:
        return 'openrouter';
    }
  }

  String get label {
    switch (this) {
      case AiProvider.gemini:
        return 'Gemini';
      case AiProvider.groq:
        return 'Groq';
      case AiProvider.openRouter:
        return 'OpenRouter';
    }
  }

  String get keyUrl {
    switch (this) {
      case AiProvider.gemini:
        return 'aistudio.google.com';
      case AiProvider.groq:
        return 'console.groq.com';
      case AiProvider.openRouter:
        return 'openrouter.ai/keys';
    }
  }

  String get keysPrefKey => 'ai_keys_$id';

  static AiProvider fromId(String? id) {
    switch (id) {
      case 'groq':
        return AiProvider.groq;
      case 'openrouter':
        return AiProvider.openRouter;
      default:
        return AiProvider.gemini;
    }
  }
}

/// إعدادات الذكاء: المزود المفضل + قوائم مفاتيح لكل مزود.
class AiSettings {
  final AiProvider preferred;
  final Map<AiProvider, List<String>> keys;

  const AiSettings({required this.preferred, required this.keys});

  bool get hasAnyKey => keys.values.any((list) => list.isNotEmpty);

  static Future<AiSettings> load(SharedPreferences prefs) async {
    // ترحيل المفتاح القديم المنفرد (gemini_api_key) إلى القائمة الجديدة.
    final oldKey = prefs.getString('gemini_api_key') ?? '';
    var geminiKeys = prefs.getStringList('ai_keys_gemini') ?? <String>[];
    if (oldKey.trim().isNotEmpty && geminiKeys.isEmpty) {
      geminiKeys = [oldKey.trim()];
      await prefs.setStringList('ai_keys_gemini', geminiKeys);
      await prefs.remove('gemini_api_key');
    }
    final map = <AiProvider, List<String>>{};
    for (final p in AiProvider.values) {
      map[p] = (prefs.getStringList(p.keysPrefKey) ?? <String>[])
          .map((k) => k.trim())
          .where((k) => k.isNotEmpty)
          .toList();
    }
    return AiSettings(
      preferred: AiProviderInfo.fromId(prefs.getString('ai_provider')),
      keys: map,
    );
  }

  Future<void> saveKeys(
      SharedPreferences prefs, AiProvider provider, List<String> list) async {
    await prefs.setStringList(provider.keysPrefKey, list);
  }

  Future<void> savePreferred(
      SharedPreferences prefs, AiProvider provider) async {
    await prefs.setString('ai_provider', provider.id);
  }
}

/// نتيجة التوليد: الشرائح + المزود الذي استُخدم فعلاً + ملاحظة التبديل.
class GenerationResult {
  final List<GeneratedSlide> slides;
  final String providerLabel;
  final bool offline;
  final String? note;

  const GenerationResult({
    required this.slides,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// تعليمات النظام: خبير عروض تقديمية فقط، يجيب بالعربية، ببنية قصصية.
const String _systemInstruction = '''
أنت خبيرة عروض تقديمية محترفة اسمها رحاب، متخصصة في العروض التقديمية فقط.
تجيبين باللغة العربية دائماً، وبأسلوب لطيف وواضح.

ابنِ كل عرض على بنية القصة (سرد قصصي):
افتتاحية جذابة تخطف الانتباه ← المشكلة التي يعاني منها الجمهور ← الحل خطوة بخطوة ← خاتمة قوية بدعوة للعمل.

عندما يُطلب منك مخطط عرض، أعيديه بصيغة منظمة شريحة بشريحة، واستخدمي هذا القالب بالضبط لكل شريحة:

الشريحة 1: [عنوان الشريحة]
التخطيط: [نوع التخطيط: عنوان / نقاط / مقارنة / خط زمني / اقتباس / أرقام / صورة ونص]
• [نقطة 1]
• [نقطة 2]
• [نقطة 3]
المحتوى البصري: [صورة / أيقونة / رسم بياني / جدول / لا شيء — مع وصف قصير لما يُعرض]
نصيحة تصميم: [نصيحة قصيرة واحدة]
ملاحظات المتحدث: [جملة قصيرة يقولها المتحدث]

القواعد:
- لا تكتبي مقدمات طويلة قبل الشرائح ولا خاتمة طويلة بعدها.
- النقاط قصيرة (سطر واحد لكل نقطة).
- اقترحي محتوى بصرياً مناسباً لكل شريحة.
- إذا سُئلت عن شيء خارج العروض التقديمية، اعتذري بلطف وأعيدي الحديث إلى العروض التقديمية.
''';

String _buildPrompt({
  required String topic,
  required int slideCount,
  required String audience,
  required String themeName,
  required String themeColors,
  String? customPrompt,
}) {
  if (customPrompt != null && customPrompt.trim().isNotEmpty) {
    return '''
$customPrompt

ملاحظات إضافية للتوليد:
- عدد الشرائح المطلوب: $slideCount
- الثيم المختار: $themeName (ألوانه: $themeColors) — راعي ألوان الثيم في اقتراحات التصميم.
- اتبعي بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة.
- التزمي بالقالب المطلوب لكل شريحة.
''';
  }
  return '''
أنشئي مخطط عرض تقديمي كامل بالعربية:
- الموضوع: $topic
- عدد الشرائح: $slideCount
- الجمهور: $audience
- الثيم المختار: $themeName (ألوانه: $themeColors) — راعي ألوان الثيم في اقتراحات التصميم.

اتبعي بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة.
والتزمي بالقالب المطلوب لكل شريحة (الشريحة، التخطيط، النقاط، المحتوى البصري، نصيحة تصميم، ملاحظات المتحدث).
''';
}

/// استثناء HTTP من مزود (يحمل رمز الحالة لتمييز بلوغ الحد اليومي).
class _HttpAiException implements Exception {
  final int status;
  final String body;

  _HttpAiException(this.status, this.body);

  bool get isQuota =>
      status == 429 ||
      body.toLowerCase().contains('quota') ||
      body.toLowerCase().contains('rate limit') ||
      body.toLowerCase().contains('rate_limit');

  @override
  String toString() => 'HTTP $status';
}

Future<String> _generateWithGemini({
  required String apiKey,
  required String prompt,
}) async {
  final model = GenerativeModel(
    model: 'gemini-2.0-flash',
    apiKey: apiKey.trim(),
    systemInstruction: Content.text(_systemInstruction),
  );
  final response = await model.generateContent([Content.text(prompt)]);
  final text = response.text;
  if (text == null || text.trim().isEmpty) {
    throw Exception('empty-response');
  }
  return text;
}

Future<String> _chatCompletion({
  required String url,
  required String apiKey,
  required String model,
  required String prompt,
  Map<String, String>? extraHeaders,
}) async {
  final response = await http
      .post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${apiKey.trim()}',
          ...?extraHeaders,
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            {'role': 'system', 'content': _systemInstruction},
            {'role': 'user', 'content': prompt},
          ],
          'temperature': 0.7,
        }),
      )
      .timeout(const Duration(seconds: 90));
  if (response.statusCode != 200) {
    throw _HttpAiException(response.statusCode, response.body);
  }
  final data = jsonDecode(response.body) as Map<String, dynamic>;
  final choices = data['choices'] as List<dynamic>?;
  String? text;
  if (choices != null && choices.isNotEmpty) {
    final message = (choices.first as Map<String, dynamic>)['message']
        as Map<String, dynamic>?;
    text = message?['content'] as String?;
  }
  if (text == null || text.trim().isEmpty) {
    throw Exception('empty-response');
  }
  return text;
}

Future<String> _generateWithProvider({
  required AiProvider provider,
  required String apiKey,
  required String prompt,
}) async {
  switch (provider) {
    case AiProvider.gemini:
      return _generateWithGemini(apiKey: apiKey, prompt: prompt);
    case AiProvider.groq:
      return _chatCompletion(
        url: 'https://api.groq.com/openai/v1/chat/completions',
        apiKey: apiKey,
        model: 'llama-3.3-70b-versatile',
        prompt: prompt,
      );
    case AiProvider.openRouter:
      return _chatCompletion(
        url: 'https://openrouter.ai/api/v1/chat/completions',
        apiKey: apiKey,
        model: 'meta-llama/llama-3.3-70b-instruct:free',
        prompt: prompt,
        extraHeaders: {
          'HTTP-Referer': 'https://github.com/abdouhcyt-ai/rihab-presentations-app',
          'X-Title': 'Rihab presentations',
        },
      );
  }
}

/// نتيجة توليد نص خام: النص + المزود المستخدم + هل كان دون اتصال.
class TextGenerationResult {
  final String text;
  final String providerLabel;
  final bool offline;
  final String? note;

  const TextGenerationResult({
    required this.text,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// يولّد نصاً خاماً مع تدوير تلقائي: مفاتيح المزود المفضل أولاً، ثم
/// مفاتيح المزودين الآخرين. عند فشل الكل يعيد نتيجة دون اتصال (نص فارغ).
Future<TextGenerationResult> generateTextWithFallback({
  required AiSettings settings,
  required String prompt,
}) async {
  final order = <AiProvider>[
    settings.preferred,
    ...AiProvider.values.where((p) => p != settings.preferred),
  ];

  String? quotaProvider;
  for (final provider in order) {
    final keys = settings.keys[provider] ?? const <String>[];
    for (final key in keys) {
      try {
        final text = await _generateWithProvider(
          provider: provider,
          apiKey: key,
          prompt: prompt,
        );
        final switched = provider != settings.preferred;
        return TextGenerationResult(
          text: text,
          providerLabel: provider.label,
          note: switched
              ? 'بلغ ${settings.preferred.label} حده اليومي أو تعذّر، فاستخدم التطبيق ${provider.label} تلقائياً 🌸'
              : null,
        );
      } catch (e) {
        if (e is _HttpAiException && e.isQuota) {
          quotaProvider ??= provider.label;
        }
        continue; // جرّبي المفتاح التالي ثم المزود التالي تلقائياً.
      }
    }
  }

  return TextGenerationResult(
    text: '',
    providerLabel: 'دون اتصال',
    offline: true,
    note: settings.hasAnyKey
        ? 'تعذّرت كل المزودات${quotaProvider != null ? ' (بلغ $quotaProvider حده اليومي)' : ''}، فعرض التطبيق بديلاً دون اتصال 🌸'
        : 'لا يوجد مفتاح بعد — أضيفي مفتاحاً مجانياً في الإعدادات (Gemini أو Groq أو OpenRouter) ليتولى الذكاء الكتابة 🌸',
  );
}

/// يولّد مخطط عرض مع تدوير تلقائي: مفاتيح المزود المفضل أولاً، ثم مفاتيح
/// المزودين الآخرين، ثم المولّد دون اتصال كملاذ أخير (يعمل دائماً).
/// لا يرمي استثناءً أبداً: الفشل الكامل يعيد مخططاً دون اتصال مع ملاحظة.
Future<GenerationResult> generatePresentationWithFallback({
  required AiSettings settings,
  required String topic,
  required int slideCount,
  required String audience,
  required String themeName,
  required String themeColors,
  String? customPrompt,
}) async {
  final prompt = _buildPrompt(
    topic: topic,
    slideCount: slideCount,
    audience: audience,
    themeName: themeName,
    themeColors: themeColors,
    customPrompt: customPrompt,
  );

  final result = await generateTextWithFallback(
    settings: settings,
    prompt: prompt,
  );
  if (!result.offline) {
    return GenerationResult(
      slides: parseGeneratedSlides(result.text),
      providerLabel: result.providerLabel,
      note: result.note,
    );
  }

  // الملاذ الأخير: مخطط منظّم دون اتصال — يعمل دائماً وبلا حدود.
  final slides = generateOfflineOutline(
    topic: topic,
    slideCount: slideCount,
    audience: audience,
    themeName: themeName,
  );
  return GenerationResult(
    slides: slides,
    providerLabel: 'دون اتصال',
    offline: true,
    note: settings.hasAnyKey
        ? 'تعذّرت كل المزودات، فأنشأ التطبيق مخططاً منظّماً دون اتصال 🌸 أضيفي مفاتيح أخرى في الإعدادات لخيارات أوسع.'
        : 'لا يوجد مفتاح بعد — هذا مخطط منظّم دون اتصال 🌸 أضيفي مفتاحاً مجانياً في الإعدادات (Gemini أو Groq أو OpenRouter) ليتولى الذكاء الكتابة.',
  );
}

/// نتيجة توليد الأسئلة المتوقعة.
class QaGenerationResult {
  final List<QaPair> items;
  final String providerLabel;
  final bool offline;
  final String? note;

  const QaGenerationResult({
    required this.items,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// يحلل نص رد الذكاء إلى أزواج (سؤال / إجابة).
/// يقبل صيغ «سؤال: ...» و«إجابة: ...» أو ترقيماً رقمياً «1. ...».
List<QaPair> parseQaPairs(String text) {
  final items = <QaPair>[];
  String? question;
  final answerBuf = StringBuffer();

  void flush() {
    if (question != null) {
      final q = question!
          .replaceAll(RegExp(r'^[\*#\-•\s]+'), '')
          .replaceFirst(RegExp(r'^(سؤال|س)\s*:?\s*'), '')
          .trim();
      final a = answerBuf.toString().trim();
      if (q.isNotEmpty) {
        items.add(QaPair(
          question: q,
          answer: a.isEmpty ? 'فكّري في إجابة مختصرة من محتوى عرضك 🌸' : a,
        ));
      }
    }
    question = null;
    answerBuf.clear();
  }

  for (final raw in text.split('\n')) {
    final line = raw.trim();
    if (line.isEmpty) continue;
    if (line.startsWith('سؤال') || line.startsWith('س:')) {
      flush();
      question = line;
    } else if (line.startsWith('إجابة') ||
        line.startsWith('الإجابة') ||
        line.startsWith('ج:')) {
      final part = line
          .replaceFirst(RegExp(r'^(إجابة|الإجابة|ج)\s*:?\s*'), '')
          .trim();
      if (answerBuf.isNotEmpty && part.isNotEmpty) answerBuf.write(' ');
      answerBuf.write(part);
    } else if (RegExp(r'^\d+[\.\)]\s').hasMatch(line)) {
      flush();
      question =
          line.replaceFirst(RegExp(r'^\d+[\.\)]\s*'), '').trim();
    } else if (question != null) {
      if (answerBuf.isNotEmpty) answerBuf.write(' ');
      answerBuf.write(line);
    }
  }
  flush();
  return items;
}

/// يولّد أسئلة متوقعة من الجمهور مع إجابات مقترحة مختصرة.
/// عند غياب المفاتيح أو فشل كل المزودين يعيد أسئلة عامة جاهزة.
Future<QaGenerationResult> generateExpectedQuestions({
  required AiSettings settings,
  required String topic,
}) async {
  final prompt = '''
اقترحي 6 أسئلة متوقعة قد يطرحها الجمهور بعد عرض تقديمي عن "$topic"،
مع إجابة مقترحة مختصرة (جملة أو جملتان) لكل سؤال.
أعيديها بالعربية وبهذه الصيغة بالضبط، دون مقدمات:

سؤال: [نص السؤال]
إجابة: [الإجابة المقترحة المختصرة]
''';

  final result = await generateTextWithFallback(
    settings: settings,
    prompt: prompt,
  );
  if (!result.offline) {
    final parsed = parseQaPairs(result.text);
    if (parsed.isNotEmpty) {
      return QaGenerationResult(
        items: parsed,
        providerLabel: result.providerLabel,
        note: result.note,
      );
    }
  }

  return QaGenerationResult(
    items: genericExpectedQuestions(topic),
    providerLabel: 'دون اتصال',
    offline: true,
    note: result.offline
        ? '${result.note ?? ''} — هذه أسئلة عامة جاهزة يمكنك تخصيصها لموضوعك 🌸'
        : 'هذه أسئلة عامة جاهزة يمكنك تخصيصها لموضوعك 🌸',
  );
}

/// نتيجة توليد العناوين الجذابة.
class TitlesGenerationResult {
  final List<String> titles;
  final String providerLabel;
  final bool offline;
  final String? note;

  const TitlesGenerationResult({
    required this.titles,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// يولّد 5 عناوين جذابة لعرض تقديمي عن موضوع معيّن.
/// عند غياب المفاتيح أو فشل كل المزودين يعيد عناوين من قوالب مدمجة.
Future<TitlesGenerationResult> generateCatchyTitles({
  required AiSettings settings,
  required String topic,
}) async {
  final prompt = '''
اقترحي 5 عناوين جذابة بالعربية لعرض تقديمي عن "$topic".
كل عنوان في سطر مستقل، بدون أرقام وبدون شرح إضافي.
العناوين قصيرة، مثيرة للفضول، ومناسبة لجمهور عام.
''';

  final result = await generateTextWithFallback(
    settings: settings,
    prompt: prompt,
  );
  if (!result.offline) {
    final titles = result.text.split('\n').map((line) {
      var t = line.trim();
      t = t.replaceFirst(RegExp(r'^\d+[\.\)]\s*'), '');
      t = t.replaceAll(RegExp(r'^[\-•\*]+'), '').trim();
      // أزلِ علامات الاقتباس من البداية والنهاية.
      while (t.isNotEmpty && '«»"\' '.contains(t[0])) {
        t = t.substring(1).trim();
      }
      while (t.isNotEmpty && '»"\' '.contains(t[t.length - 1])) {
        t = t.substring(0, t.length - 1).trim();
      }
      return t;
    }).where((l) => l.isNotEmpty && l.length > 3).take(5).toList();
    if (titles.isNotEmpty) {
      return TitlesGenerationResult(
        titles: titles,
        providerLabel: result.providerLabel,
        note: result.note,
      );
    }
  }

  return TitlesGenerationResult(
    titles: generateOfflineTitles(topic),
    providerLabel: 'دون اتصال',
    offline: true,
    note: result.offline
        ? '${result.note ?? ''} — هذه عناوين من قوالب مدمجة 🌸'
        : 'هذه عناوين من قوالب مدمجة 🌸',
  );
}

/// نتيجة تحليل موضوع/مهمة عرض.
class TaskAnalysisResult {
  final TaskAnalysis analysis;
  final String providerLabel;
  final bool offline;
  final String? note;

  const TaskAnalysisResult({
    required this.analysis,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// يحلل نص رد الذكاء إلى تحليل منظم (جمهور/هدف/صعوبة/زوايا/بنية).
TaskAnalysis parseTaskAnalysis(String text) {
  var audience = '';
  var goal = '';
  var difficulty = '';
  final angles = <String>[];
  final structure = <String>[];
  var section = '';

  String clean(String s) {
    return s
        .replaceAll(RegExp(r'^[\-•\*\d\.\)\s]+'), '')
        .replaceAll(RegExp(r'^[\*#\-•\s]+'), '')
        .trim();
  }

  for (final raw in text.split('\n')) {
    final line = raw.trim();
    if (line.isEmpty) continue;
    if (line.startsWith('الجمهور')) {
      section = 'audience';
      audience = line.replaceFirst(RegExp(r'^الجمهور\s*:?\s*'), '').trim();
    } else if (line.startsWith('الهدف')) {
      section = 'goal';
      goal = line.replaceFirst(RegExp(r'^الهدف\s*:?\s*'), '').trim();
    } else if (line.startsWith('الصعوبة') || line.startsWith('مستوى الصعوبة')) {
      section = 'difficulty';
      difficulty = line
          .replaceFirst(RegExp(r'^(الصعوبة|مستوى الصعوبة)\s*:?\s*'), '')
          .trim();
    } else if (line.startsWith('الزوايا')) {
      section = 'angles';
    } else if (line.startsWith('البنية')) {
      section = 'structure';
    } else if (section == 'angles') {
      final item = clean(line);
      if (item.isNotEmpty) angles.add(item);
    } else if (section == 'structure') {
      final item = clean(line);
      if (item.isNotEmpty) structure.add(item);
    } else if (section == 'audience' && audience.isEmpty) {
      audience = line;
    } else if (section == 'goal' && goal.isEmpty) {
      goal = line;
    } else if (section == 'difficulty' && difficulty.isEmpty) {
      difficulty = line;
    }
  }

  return TaskAnalysis(
    audience: audience.isEmpty ? 'حدّديه بنفسك — من سيستمع إلى عرضك؟' : audience,
    goal: goal.isEmpty
        ? 'حدّدي الهدف في جملة واحدة: ماذا تريدين أن يفعل الجمهور بعد عرضك؟'
        : goal,
    difficulty: difficulty.isEmpty ? 'موضوع متوسط — مناسب لعرض من 8 إلى 12 شريحة.' : difficulty,
    angles: angles,
    structure: structure,
    guidingQuestions: const [
      'من جمهوري بالضبط؟ وماذا يعرف مسبقاً؟',
      'ما الرسالة الواحدة التي يجب أن يتذكرها؟',
      'ما أصعب نقطة في الموضوع؟ وكيف أبسّطها؟',
      'ما الدليل (رقم/مثال/قصة) الذي يثبت كلامي؟',
      'كم شريحة أحتاج فعلاً؟ (الأقل غالباً أفضل)',
    ],
  );
}

/// يحلّل نص مهمة أو موضوع عرض: الجمهور، الهدف، الصعوبة، الزوايا، البنية.
/// عند غياب المفاتيح أو فشل كل المزودين يعيد تحليلاً مبسّطاً دون اتصال.
Future<TaskAnalysisResult> analyzeTask({
  required AiSettings settings,
  required String taskText,
}) async {
  final prompt = '''
حلّلي نص المهمة التالية لعرض تقديمي، وأعيدي التحليل بالعربية
بهذه الصيغة بالضبط، دون مقدمات:

الجمهور: [من الجمهور المستهدف؟]
الهدف: [ما الهدف من العرض في جملة واحدة؟]
الصعوبة: [مستوى الصعوبة: سهل/متوسط/صعب — ولماذا؟]
الزوايا:
• [زاوية مهمة 1]
• [زاوية مهمة 2]
• [زاوية مهمة 3]
البنية:
• [خطوة البنية 1]
• [خطوة البنية 2]
• [خطوة البنية 3]
• [خطوة البنية 4]

نص المهمة:
$taskText
''';

  final result = await generateTextWithFallback(
    settings: settings,
    prompt: prompt,
  );
  if (!result.offline) {
    final parsed = parseTaskAnalysis(result.text);
    final useful =
        parsed.angles.isNotEmpty || parsed.structure.isNotEmpty;
    if (useful) {
      return TaskAnalysisResult(
        analysis: parsed,
        providerLabel: result.providerLabel,
        note: result.note,
      );
    }
  }

  return TaskAnalysisResult(
    analysis: analyzeTaskOffline(taskText),
    providerLabel: 'دون اتصال',
    offline: true,
    note: result.offline
        ? '${result.note ?? ''} — هذا تحليل مبسّط يوجّهك بأسئلة تجيبين عنها بنفسك 🌸'
        : 'هذا تحليل مبسّط يوجّهك بأسئلة تجيبين عنها بنفسك 🌸',
  );
}

/// نتيجة تحليل العرض الكامل.
class FullAnalysisResult {
  final FullAnalysis analysis;
  final String providerLabel;
  final bool offline;
  final String? note;

  const FullAnalysisResult({
    required this.analysis,
    required this.providerLabel,
    this.offline = false,
    this.note,
  });
}

/// يحلل تقرير الذكاء المنظم إلى FullAnalysis.
/// الصيغة المتوقعة: عناوين محاور ثم أسطر «قوة:» و«ضعف:» و«إصلاح:»
/// و«المحتوى: 85» للدرجات.
FullAnalysis parseFullAnalysis(String text) {
  var section = '';
  final sections = <String, StringBuffer>{
    'content': StringBuffer(),
    'slides': StringBuffer(),
    'design': StringBuffer(),
    'delivery': StringBuffer(),
    'audience': StringBuffer(),
  };
  final strengths = <String>[];
  final weaknesses = <String>[];
  final fixes = <String>[];
  final scores = <String, int>{};

  void addToSection(String line) {
    if (section.isEmpty) return;
    final buf = sections[section];
    if (buf == null) return;
    if (buf.isNotEmpty) buf.write('\n');
    buf.write(line);
  }

  for (final raw in text.split('\n')) {
    final line = raw.trim();
    if (line.isEmpty) continue;
    if (line.startsWith('تحليل المحتوى')) {
      section = 'content';
      continue;
    }
    if (line.startsWith('تحليل الشرائح') || line.startsWith('تحليل كل شريحة')) {
      section = 'slides';
      continue;
    }
    if (line.startsWith('تحليل التصميم')) {
      section = 'design';
      continue;
    }
    if (line.startsWith('تحليل الإلقاء') || line.startsWith('تحليل الوقت')) {
      section = 'delivery';
      continue;
    }
    if (line.startsWith('تحليل الجمهور')) {
      section = 'audience';
      continue;
    }
    if (line.startsWith('النقاط') ||
        line.startsWith('التقرير النهائي') ||
        line.startsWith('الدرجات')) {
      section = '';
      // قد يأتي سطر درجات في السطر نفسه بعد «الدرجات:» — تجاهليه هنا.
      continue;
    }
    final scoreMatch =
        RegExp(r'^(المحتوى|الشرائح|التصميم|الإلقاء والوقت|الجمهور)\s*:\s*(\d{1,3})')
            .firstMatch(line);
    if (scoreMatch != null) {
      final value = int.tryParse(scoreMatch.group(2) ?? '') ?? 0;
      scores[scoreMatch.group(1)!] = value.clamp(0, 100);
      continue;
    }
    if (line.startsWith('قوة:') || line.startsWith('قوة :')) {
      final item = line.replaceFirst(RegExp(r'^قوة\s*:?\s*'), '').trim();
      if (item.isNotEmpty) strengths.add(item);
      continue;
    }
    if (line.startsWith('ضعف:') || line.startsWith('ضعف :')) {
      final item = line.replaceFirst(RegExp(r'^ضعف\s*:?\s*'), '').trim();
      if (item.isNotEmpty) weaknesses.add(item);
      continue;
    }
    if (line.startsWith('إصلاح:') || line.startsWith('إصلاح :')) {
      final item = line.replaceFirst(RegExp(r'^إصلاح\s*:?\s*'), '').trim();
      if (item.isNotEmpty) fixes.add(item);
      continue;
    }
    addToSection(line.replaceAll(RegExp(r'^[\-•\*]\s*'), ''));
  }

  String textOf(String key) {
    final value = sections[key]!.toString().trim();
    return value.isEmpty ? 'لم يقدّم الذكاء تفاصيل كافية لهذا المحور.' : value;
  }

  int scoreOf(String axis, int fallback) {
    return scores[axis] ?? fallback;
  }

  return FullAnalysis(
    content: textOf('content'),
    slides: textOf('slides'),
    design: textOf('design'),
    delivery: textOf('delivery'),
    audience: textOf('audience'),
    scores: [
      AxisScore(axis: 'المحتوى', score: scoreOf('المحتوى', 75)),
      AxisScore(axis: 'الشرائح', score: scoreOf('الشرائح', 75)),
      AxisScore(axis: 'التصميم', score: scoreOf('التصميم', 75)),
      AxisScore(axis: 'الإلقاء والوقت', score: scoreOf('الإلقاء والوقت', 75)),
      AxisScore(axis: 'الجمهور', score: scoreOf('الجمهور', 75)),
    ],
    strengths: strengths,
    weaknesses: weaknesses,
    fixes: fixes,
  );
}

/// يحلّل عرضاً تقديمياً بالتفصيل الكامل (5 محاور + درجات + قوة/ضعف/إصلاح).
/// عند غياب المفاتيح أو فشل كل المزودين يعيد تحليلاً بالقواعد المدمجة.
Future<FullAnalysisResult> analyzePresentation({
  required AiSettings settings,
  required String topic,
  required String audience,
  required int slideCount,
  required int availableMinutes,
  required String slidesText,
}) async {
  final prompt = '''
حلّلي عرضاً تقديمياً بالتفصيل الكامل، وأعيدي التقرير بالعربية
بهذه الصيغة بالضبط، دون مقدمات خارجها:

تحليل المحتوى:
[وضوح الرسالة الواحدة، قوة الافتتاحية، تدفق القصة والترتيب المنطقي، توازن المقدمة/العرض/الخاتمة، وجود أمثلة وأرقام]

تحليل الشرائح:
[قوة العناوين، كمية النص (حد 6 أسطر في الشريحة)، جودة النقاط، هل الشرائح تُقرأ أم تُروى]

تحليل التصميم:
[تناسق الألوان، التباين والقراءة، أحجام الخطوط، اتساق الثيم، جودة الصور]

تحليل الإلقاء والوقت:
[الوقت لكل شريحة، الوقت الكلي مقابل المتاح، سرعة الكلام، الانتقالات بين الشرائح]

تحليل الجمهور:
[هل العرض مناسب لجمهوره؟ ما الأسئلة المتوقعة؟ وما النقاط التي قد يصعب فهمها؟]

النقاط:
قوة: [نقطة قوة 1]
قوة: [نقطة قوة 2]
ضعف: [نقطة ضعف 1]
ضعف: [نقطة ضعف 2]
إصلاح: [ماذا يغيّر بالضبط لإصلاح نقطة الضعف 1]
إصلاح: [ماذا يغيّر بالضبط لإصلاح نقطة الضعف 2]

الدرجات:
المحتوى: [رقم من 0 إلى 100]
الشرائح: [رقم من 0 إلى 100]
التصميم: [رقم من 0 إلى 100]
الإلقاء والوقت: [رقم من 0 إلى 100]
الجمهور: [رقم من 0 إلى 100]

تفاصيل العرض:
- الموضوع: $topic
- الجمهور: $audience
- عدد الشرائح: $slideCount
- الوقت المتاح: $availableMinutes دقيقة
- نص الشرائح:
$slidesText
''';

  final result = await generateTextWithFallback(
    settings: settings,
    prompt: prompt,
  );
  if (!result.offline) {
    final parsed = parseFullAnalysis(result.text);
    final hasContent = parsed.content.isNotEmpty &&
        parsed.content != 'لم يقدّم الذكاء تفاصيل كافية لهذا المحور.';
    if (hasContent) {
      return FullAnalysisResult(
        analysis: parsed,
        providerLabel: result.providerLabel,
        note: result.note,
      );
    }
  }

  return FullAnalysisResult(
    analysis: analyzePresentationOffline(
      topic: topic,
      audience: audience,
      slideCount: slideCount,
      availableMinutes: availableMinutes,
      slidesText: slidesText,
    ),
    providerLabel: 'دون اتصال',
    offline: true,
    note: result.offline
        ? '${result.note ?? ''} — هذا تحليل بالقواعد المدمجة (وليس بالذكاء)، بنفس المحاور 🌸'
        : 'هذا تحليل بالقواعد المدمجة (وليس بالذكاء)، بنفس المحاور 🌸',
  );
}

/// واجهة قديمة (مفتاح Gemini واحد): تعمل عبر التدوير التلقائي نفسه.
Future<List<GeneratedSlide>> generatePresentation({
  required String apiKey,
  required String topic,
  required int slideCount,
  required String audience,
  required String themeName,
  required String themeColors,
  String? customPrompt,
}) async {
  final result = await generatePresentationWithFallback(
    settings: AiSettings(
      preferred: AiProvider.gemini,
      keys: {AiProvider.gemini: [apiKey]},
    ),
    topic: topic,
    slideCount: slideCount,
    audience: audience,
    themeName: themeName,
    themeColors: themeColors,
    customPrompt: customPrompt,
  );
  return result.slides;
}

/// مولّد مخطط دون اتصال: يبني عرضاً منظّماً من قوالب مدمجة حسب الموضوع
/// وعدد الشرائح وبنية القصة — يعمل دائماً وبلا حدود.
List<GeneratedSlide> generateOfflineOutline({
  required String topic,
  required int slideCount,
  required String audience,
  required String themeName,
}) {
  final count = slideCount.clamp(3, 15);
  final slides = <GeneratedSlide>[];

  const stepTitles = [
    'افهمي الأساس أولاً',
    'خططي قبل أن تبدئي',
    'اختاري أدواتك بذكاء',
    'صممي ببساطة وأناقة',
    'تدرّبي على الإلقاء',
    'تفاعلي مع الجمهور',
    'راجعي وحسّني عرضك',
    'أضيفي لمستك الخاصة',
    'جهّزي أسئلة الجمهور',
  ];

  GeneratedSlide slide({
    required String title,
    required List<String> points,
    required String layout,
    required String visual,
    required String designTip,
    required String speakerNote,
  }) =>
      GeneratedSlide(
        title: title,
        points: points,
        layout: layout,
        visual: visual,
        designTip: designTip,
        speakerNote: speakerNote,
      );

  // 1) الافتتاحية.
  slides.add(slide(
    title: topic,
    points: [
      'عرض تقديمي حول: $topic',
      'الجمهور: $audience',
      'الثيم: $themeName',
    ],
    layout: 'عنوان',
    visual: 'صورة تعبيرية جذابة عن $topic',
    designTip: 'عنوان كبير واحد فقط في الشريحة، وخط واضح.',
    speakerNote: 'رحّبي بالجمهور وقدّمي الموضوع بجملة واحدة جذابة.',
  ));

  if (count == 3) {
    slides.add(slide(
      title: 'لماذا يهمّنا $topic؟',
      points: [
        'المشكلة: كثيرون يجدون $topic صعباً أو مربكاً.',
        'السبب: غياب شرح بسيط وخطوات واضحة.',
        'الحل: عرض منظّم يشرح الموضوع خطوة بخطوة.',
      ],
      layout: 'نقاط',
      visual: 'أيقونة تعبّر عن المشكلة',
      designTip: 'ثلاث نقاط كحد أقصى في الشريحة الواحدة.',
      speakerNote: 'اسألي الجمهور: من واجه هذه المشكلة من قبل؟',
    ));
    slides.add(slide(
      title: 'الخلاصة ودعوة للعمل',
      points: [
        '$topic أبسط مما يبدو عند تنظيمه في خطوات.',
        'ابدئي اليوم بتطبيق أول خطوة من هذا العرض.',
        'شاركي العرض مع من يحتاجه 🌸',
      ],
      layout: 'اقتباس',
      visual: 'صورة ختامية ملهمة',
      designTip: 'اختمي بجملة واحدة قوية تبقى في الذاكرة.',
      speakerNote: 'اختمي بابتسامة وادعي الجمهور للتجربة.',
    ));
    return slides;
  }

  // 2) المشكلة.
  slides.add(slide(
    title: 'لماذا يهمّنا $topic؟',
    points: [
      'المشكلة: كثيرون يجدون $topic صعباً أو مربكاً.',
      'السبب: غياب شرح بسيط وخطوات واضحة.',
      'التكلفة: ضياع الوقت ونتائج أضعف مما نستحق.',
    ],
    layout: 'مقارنة',
    visual: 'رسم بياني يوضح الفجوة بين الواقع والمطلوب',
    designTip: 'قارني بين الوضع الحالي والوضع المطلوب في عمودين.',
    speakerNote: 'اسألي الجمهور: من واجه هذه المشكلة من قبل؟',
  ));

  // 3) الحل خطوة بخطوة (الشرائح الوسطى).
  final middleCount = count - 3;
  const layouts = ['نقاط', 'خط زمني', 'أرقام', 'صورة ونص', 'مقارنة'];
  const visuals = [
    'أيقونة تعبّر عن الخطوة',
    'صورة توضيحية للخطوة',
    'رسم بياني بسيط بالأرقام',
    'جدول صغير يقارن الخيارات',
    'مخطط خطوات مرقّم',
  ];
  for (var i = 0; i < middleCount; i++) {
    final step = stepTitles[i % stepTitles.length];
    slides.add(slide(
      title: 'الخطوة ${i + 1}: $step',
      points: [
        'ما الذي نفعله في هذه الخطوة من أجل $topic؟',
        'كيف نطبّقها عملياً بأدوات بسيطة؟',
        'ما الخطأ الشائع هنا وكيف نتجنبه؟',
      ],
      layout: layouts[i % layouts.length],
      visual: visuals[i % visuals.length],
      designTip: 'فكرة واحدة في الشريحة، وكلمات قليلة وخط كبير.',
      speakerNote: 'اشرحي الخطوة بمثال واحد قصير من الواقع.',
    ));
  }

  // 4) الخاتمة.
  slides.add(slide(
    title: 'الخلاصة ودعوة للعمل',
    points: [
      '$topic أبسط مما يبدو عند تنظيمه في خطوات.',
      'ابدئي اليوم بتطبيق أول خطوة من هذا العرض.',
      'شاركي العرض مع من يحتاجه 🌸',
    ],
    layout: 'اقتباس',
    visual: 'صورة ختامية ملهمة',
    designTip: 'اختمي بجملة واحدة قوية تبقى في الذاكرة.',
    speakerNote: 'اختمي بابتسامة وادعي الجمهور للتجربة.',
  ));

  return slides;
}

/// يحلل نص رد الذكاء إلى قائمة شرائح منظمة.
List<GeneratedSlide> parseGeneratedSlides(String text) {
  final slides = <GeneratedSlide>[];
  // قسّم النص على عناوين «الشريحة N:»
  final parts = text.split(RegExp(r'الشريحة\s*\d+\s*:'));
  // الجزء الأول قبل أول شريحة يُهمل (مقدمة محتملة).
  for (var i = 1; i < parts.length; i++) {
    final block = parts[i];
    final lines = block
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    if (lines.isEmpty) continue;

    var title = lines.first;
    // أزلِ أي بقايا تنسيق من العنوان.
    title = title.replaceAll(RegExp(r'^[\*#\-•\s]+'), '').trim();

    String layout = 'نقاط';
    String visual = 'أيقونة مناسبة للموضوع';
    String tip = 'اتركي فراغاً كافياً حول النص.';
    String note = '';
    final points = <String>[];

    for (final line in lines.skip(1)) {
      if (line.startsWith('التخطيط:')) {
        layout = line.replaceFirst('التخطيط:', '').trim();
      } else if (line.startsWith('المحتوى البصري:')) {
        visual = line.replaceFirst('المحتوى البصري:', '').trim();
      } else if (line.startsWith('نصيحة تصميم:')) {
        tip = line.replaceFirst('نصيحة تصميم:', '').trim();
      } else if (line.startsWith('ملاحظات المتحدث:')) {
        note = line.replaceFirst('ملاحظات المتحدث:', '').trim();
      } else if (line.startsWith('•') || line.startsWith('-') || line.startsWith('*')) {
        points.add(line.replaceAll(RegExp(r'^[•\-\*\s]+'), '').trim());
      }
    }

    if (title.isEmpty) continue;
    slides.add(GeneratedSlide(
      title: title,
      points: points,
      layout: layout,
      visual: visual,
      designTip: tip,
      speakerNote: note,
    ));
  }

  // إذا فشل التحليل المنظم، أعدِ النص كاملاً كشريحة واحدة.
  if (slides.isEmpty) {
    slides.add(GeneratedSlide(
      title: 'مخطط العرض',
      points: text
          .split('\n')
          .map((l) => l.trim())
          .where((l) => l.isNotEmpty)
          .take(12)
          .toList(),
      layout: 'نقاط',
      visual: 'أيقونة مناسبة للموضوع',
      designTip: 'اتركي فراغاً كافياً حول النص.',
      speakerNote: '',
    ));
  }
  return slides;
}

/// ينسّق العرض المولّد كاملاً كنص واحد للمشاركة أو النسخ.
String formatFullPresentation({
  required String topic,
  required String themeName,
  required List<GeneratedSlide> slides,
}) {
  final buffer = StringBuffer();
  buffer.writeln('🌸 عرض تقديمي: $topic');
  buffer.writeln('الثيم: $themeName');
  buffer.writeln('عدد الشرائح: ${slides.length}');
  buffer.writeln('—'.padRight(30, '—'));
  for (var i = 0; i < slides.length; i++) {
    buffer.writeln();
    buffer.writeln(slides[i].toFormattedText(i + 1));
  }
  buffer.writeln();
  buffer.writeln('صُنع بواسطة تطبيق رحاب للعروض التقديمية 🌸');
  return buffer.toString();
}
