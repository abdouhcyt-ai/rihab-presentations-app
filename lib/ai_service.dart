// خدمة الذكاء الاصطناعي — Gemini عبر حزمة google_generative_ai الرسمية.
// لا يوجد أي مفتاح API في الكود: المفتاح يدخله عبدو في الإعدادات ويُحفظ
// محلياً في shared_preferences فقط.
import 'package:google_generative_ai/google_generative_ai.dart';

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

/// يولّد مخطط عرض كامل عبر Gemini.
/// يرمي استثناءً برسالة عربية عند أي مشكلة (لا يوجد مفتاح، لا إنترنت...).
/// إذا أُعطي [customPrompt] (من «صانع النص القوي») يُستخدم كما هو مع إضافة
/// سياق الثيم، وإلا يُركَّب الطلب من الحقول المنظمة.
Future<List<GeneratedSlide>> generatePresentation({
  required String apiKey,
  required String topic,
  required int slideCount,
  required String audience,
  required String themeName,
  required String themeColors,
  String? customPrompt,
}) async {
  if (apiKey.trim().isEmpty) {
    throw Exception('لم يتم إدخال مفتاح Gemini بعد. أضيفيه من الإعدادات 🌸');
  }

  final model = GenerativeModel(
    model: 'gemini-2.0-flash',
    apiKey: apiKey.trim(),
    systemInstruction: Content.text(_systemInstruction),
  );

  final prompt = customPrompt != null && customPrompt.trim().isNotEmpty
      ? '''
$customPrompt

ملاحظات إضافية للتوليد:
- عدد الشرائح المطلوب: $slideCount
- الثيم المختار: $themeName (ألوانه: $themeColors) — راعي ألوان الثيم في اقتراحات التصميم.
- اتبعي بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة.
- التزمي بالقالب المطلوب لكل شريحة.
'''
      : '''
أنشئي مخطط عرض تقديمي كامل بالعربية:
- الموضوع: $topic
- عدد الشرائح: $slideCount
- الجمهور: $audience
- الثيم المختار: $themeName (ألوانه: $themeColors) — راعي ألوان الثيم في اقتراحات التصميم.

اتبعي بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة.
والتزمي بالقالب المطلوب لكل شريحة (الشريحة، التخطيط، النقاط، المحتوى البصري، نصيحة تصميم، ملاحظات المتحدث).
''';

  late GenerateContentResponse response;
  try {
    response = await model.generateContent([Content.text(prompt)]);
  } catch (e) {
    throw Exception(
        'تعذّر الاتصال بالذكاء الاصطناعي. تحققي من الإنترنت ومن صحة المفتاح في الإعدادات. ($e)');
  }

  final text = response.text;
  if (text == null || text.trim().isEmpty) {
    throw Exception('لم يعد الذكاء بأي نتيجة. جرّبي موضوعاً آخر 🌸');
  }
  return parseGeneratedSlides(text);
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
