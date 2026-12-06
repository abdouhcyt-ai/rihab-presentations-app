// بيانات ومنطق قسم «أدوات مساعدة 🛠️» — دوال نقية قابلة للاختبار:
// قائمة التحقق، لوحات الألوان، الموارد المجانية، حاسبة الوقت،
// الأسئلة المتوقعة العامة، عبارات الافتتاح والختام، عناوين دون اتصال،
// قواعد مدقق العرض، ومحوّل النص إلى نقاط.
import 'package:flutter/material.dart';

/// عنصر في قائمة التحقق قبل العرض.
class CheckItem {
  final String text;
  final String emoji;

  const CheckItem({required this.text, required this.emoji});
}

/// قائمة التحقق قبل العرض (10 مهام).
const List<CheckItem> preShowChecklist = [
  CheckItem(text: 'تدرّبت على العرض كاملاً بصوت عالٍ', emoji: '🎤'),
  CheckItem(text: 'راجعت الشرائح الأخيرة وصححت الأخطاء', emoji: '👀'),
  CheckItem(text: 'جهّزت نسخة احتياطية من العرض (USB / هاتف)', emoji: '💾'),
  CheckItem(text: 'فحصت جهاز العرض والكابلات', emoji: '🔌'),
  CheckItem(text: 'شحنت اللابتوب بالكامل', emoji: '🔋'),
  CheckItem(text: 'أحضرت ماءً بجانبك', emoji: '💧'),
  CheckItem(text: 'جهّزت ملاحظات المتحدث', emoji: '📝'),
  CheckItem(text: 'تأكدت من الخطوط والصور تظهر بشكل صحيح', emoji: '🔤'),
  CheckItem(text: 'حضّرت إجابات للأسئلة المتوقعة', emoji: '❓'),
  CheckItem(text: 'وصلت مبكراً وفحصت قاعة العرض', emoji: '🏫'),
];

/// لوحة ألوان مولّدة (5 ألوان متناسقة).
class ColorPalette {
  final String name;
  final String description;
  final List<Color> colors;

  const ColorPalette({
    required this.name,
    required this.description,
    required this.colors,
  });
}

/// رمز HEX للون (مثل #EC407A).
String colorToHex(Color color) {
  final hex = color.value.toRadixString(16).padLeft(8, '0').substring(2);
  return '#${hex.toUpperCase()}';
}

/// يولّد 5 لوحات متناسقة من لون أساسي واحد.
List<ColorPalette> generateColorPalettes(Color base) {
  final hsl = HSLColor.fromColor(base);
  final h = hsl.hue;
  final s = hsl.saturation;
  final l = hsl.lightness;

  Color c(double hue, double sat, double light) {
    return HSLColor.fromAHSL(
      1.0,
      hue % 360,
      sat.clamp(0.0, 1.0),
      light.clamp(0.0, 1.0),
    ).toColor();
  }

  return [
    ColorPalette(
      name: 'أحادي 🌸',
      description: 'درجات من اللون نفسه — آمنة وأنيقة',
      colors: [
        c(h, s, 0.25),
        c(h, s, 0.40),
        c(h, s, 0.55),
        c(h, s, 0.70),
        c(h, s, 0.85),
      ],
    ),
    ColorPalette(
      name: 'متمم 💜',
      description: 'لونان متقابلان — تباين قوي وجذاب',
      colors: [
        c(h, s, l),
        c(h, s, 0.80),
        c(h + 180, s, 0.50),
        c(h + 180, s, 0.70),
        c(h, 0.10, 0.95),
      ],
    ),
    ColorPalette(
      name: 'متشابه 🌷',
      description: 'ألوان متجاورة — تناغم هادئ وجميل',
      colors: [
        c(h - 30, s, 0.50),
        c(h - 15, s, 0.55),
        c(h, s, l),
        c(h + 15, s, 0.55),
        c(h + 30, s, 0.50),
      ],
    ),
    ColorPalette(
      name: 'ثلاثي 🎨',
      description: 'ثلاثة ألوان متباعدة — حيوية وتوازن',
      colors: [
        c(h, s, 0.50),
        c(h + 120, s, 0.50),
        c(h + 240, s, 0.50),
        c(h, s, 0.85),
        c(h + 120, 0.15, 0.92),
      ],
    ),
    ColorPalette(
      name: 'هادئ 🕊️',
      description: 'ألوان باهتة ناعمة — راقية ومريحة للعين',
      colors: [
        c(h, 0.35, 0.85),
        c(h, 0.40, 0.75),
        c(h, 0.45, 0.60),
        c(h + 30, 0.30, 0.80),
        c(h, 0.10, 0.95),
      ],
    ),
  ];
}

/// ألوان أساسية جاهزة لمنتقي الألوان.
const List<Color> presetBaseColors = [
  Color(0xFFEC407A), // وردي
  Color(0xFFAB47BC), // بنفسجي
  Color(0xFF5C6BC0), // نيلي
  Color(0xFF42A5F5), // أزرق
  Color(0xFF26A69A), // تركوازي
  Color(0xFF66BB6A), // أخضر
  Color(0xFFFFCA28), // ذهبي
  Color(0xFFFF7043), // برتقالي
  Color(0xFF8D6E63), // بني
  Color(0xFF78909C), // رمادي مزرق
  Color(0xFFD81B60), // وردي داكن
  Color(0xFF7E57C2), // لافندر داكن
];

/// موقع مجاني يفيد العروض التقديمية.
class FreeResource {
  final String name;
  final String emoji;
  final String description;
  final String url;

  const FreeResource({
    required this.name,
    required this.emoji,
    required this.description,
    required this.url,
  });
}

/// دليل الموارد المجانية (5 مواقع).
const List<FreeResource> freeResources = [
  FreeResource(
    name: 'Unsplash',
    emoji: '🖼️',
    description: 'صور مجانية عالية الجودة لعروضك',
    url: 'https://unsplash.com',
  ),
  FreeResource(
    name: 'Pexels',
    emoji: '📷',
    description: 'صور وفيديوهات مجانية بدون حقوق',
    url: 'https://www.pexels.com',
  ),
  FreeResource(
    name: 'Pixabay',
    emoji: '🎨',
    description: 'صور ورسوم توضيحية وأيقونات مجانية',
    url: 'https://pixabay.com',
  ),
  FreeResource(
    name: 'Flaticon',
    emoji: '✨',
    description: 'ملايين الأيقونات المجانية لشرائحك',
    url: 'https://www.flaticon.com',
  ),
  FreeResource(
    name: 'Google Fonts',
    emoji: '🔤',
    description: 'خطوط عربية ولاتينية مجانية وأنيقة',
    url: 'https://fonts.google.com',
  ),
];

/// خطة وقت العرض (بالتقائق).
class TimePlan {
  final int totalMinutes;
  final int introMinutes;
  final int bodyMinutes;
  final int conclusionMinutes;
  final int qaMinutes;
  final String advice;

  const TimePlan({
    required this.totalMinutes,
    required this.introMinutes,
    required this.bodyMinutes,
    required this.conclusionMinutes,
    required this.qaMinutes,
    required this.advice,
  });
}

/// يحسب وقت العرض الكلي وتقسيمه: مقدمة 10%، عرض 70%، خاتمة 10%، أسئلة 10%.
TimePlan calculatePresentationTime({
  required int slideCount,
  required double minutesPerSlide,
}) {
  final total = (slideCount * minutesPerSlide).round();
  final intro = (total * 0.1).round();
  final conclusion = (total * 0.1).round();
  final qa = (total * 0.1).round();
  final body = total - intro - conclusion - qa;

  final String advice;
  if (total < 10) {
    advice =
        'عرض قصير وسريع — مثالي للعروض التعريفية، احرصي أن تكون كل شريحة مركّزة جداً. ⏱️';
  } else if (total <= 20) {
    advice =
        'وقت مثالي لمعظم العروض 🌸 — كافٍ للشرح دون ملل، احرصي على مثال عملي في المنتصف.';
  } else if (total <= 30) {
    advice =
        'عرض طويل نسبياً — قسّميه بفواصل تفاعلية (سؤال للجمهور كل 10 دقائق) حتى لا يفقدوا التركيز.';
  } else {
    advice =
        'عرض طويل جداً — فكّري في تقسيمه إلى جزأين أو تقليل الشرائح، فالجمهور يفقد التركيز بعد 30 دقيقة.';
  }

  return TimePlan(
    totalMinutes: total,
    introMinutes: intro,
    bodyMinutes: body,
    conclusionMinutes: conclusion,
    qaMinutes: qa,
    advice: advice,
  );
}

/// سؤال متوقع مع إجابة مقترحة.
class QaPair {
  final String question;
  final String answer;

  const QaPair({required this.question, required this.answer});
}

/// أسئلة عامة جاهزة من قوالب مدمجة (تعمل دون مفاتيح ودون اتصال).
List<QaPair> genericExpectedQuestions(String topic) {
  return [
    QaPair(
      question: 'ما الفكرة الرئيسية من عرضك عن $topic؟',
      answer:
          'الفكرة الرئيسية هي أن $topic أبسط مما يبدو عند تنظيمه في خطوات واضحة. لخّصيها في جملة واحدة قبل العرض.',
    ),
    QaPair(
      question: 'لماذا اخترت موضوع $topic تحديداً؟',
      answer:
          'اخترته لأنه يهمّ الجمهور ويلمس حياتهم اليومية، ولأن الشرح البسيط فيه يصنع فرقاً حقيقياً.',
    ),
    QaPair(
      question: 'ما أكبر تحدٍّ في $topic؟',
      answer:
          'أكبر تحدٍّ هو البداية والتنظيم؛ والحل هو تقسيم الموضوع إلى خطوات صغيرة والتدرّب عليها واحدة واحدة.',
    ),
    QaPair(
      question: 'ما الفرق بين $topic والبدائل الأخرى؟',
      answer:
          'الفرق في البساطة والوضوح: $topic يقدّم الحل المباشر دون تعقيد، بينما البدائل تحتاج وقتاً أطول للتعلّم.',
    ),
    QaPair(
      question: 'كيف نطبّق ما شرحته في الواقع؟',
      answer:
          'ابدئي بأصغر خطوة اليوم: جرّبي مثالاً واحداً من العرض، ثم أضيفي خطوة جديدة كل يوم.',
    ),
    QaPair(
      question: 'هل لديك مثال عملي عن $topic؟',
      answer:
          'نعم — جهّزي مثالاً واحداً قصيراً من الواقع قبل العرض، فالمثال يثبّت الفكرة أكثر من أي شرح.',
    ),
    QaPair(
      question: 'ما أهم مصدر اعتمدتِ عليه؟',
      answer:
          'اعتمدت على مصادر موثوقة وخبرة عملية، ويمكنك ذكر كتاب أو موقع أو تجربة شخصية كمصدر.',
    ),
    QaPair(
      question: 'ماذا لو فشل الحل المقترح؟',
      answer:
          'الفشل خطوة تعلّم لا نهاية: راجعي الخطوة التي تعثّرت، وجرّبي البديل الأبسط، واسألي من جرّب قبلك.',
    ),
  ];
}

/// عبارات افتتاحية قوية جاهزة للنسخ.
const List<String> openingPhrases = [
  'تخيّل لو أنك تستطيع… — ابدئي بسؤال يحرّك خيال الجمهور.',
  'هل تعلم أن 8 من كل 10 أشخاص…؟ — ابدئي بإحصائية مفاجئة.',
  'قبل سنة، وقفت في نفس مكانكم… — ابدئي بقصة شخصية قصيرة.',
  'اليوم سأخبركم بسرٍّ صغير… — ابدئي بوعدٍ يثير الفضول.',
  'لو قلت لكم إن الحل أبسط مما تظنون…؟ — ابدئي بتحدٍّ لطيف.',
  'صباح الخير / مساء الخير جميعاً، سعيدة بوجودي معكم اليوم… — افتتاحية رسمية دافئة.',
  'سأبدأ بسؤال واحد: من منكم جرّب…؟ — ابدئي بسؤال تفاعلي.',
  'في الدقائق القادمة ستكتشفون… — ابدئي بخريطة سريعة للعرض.',
  'هناك خطأ شائع يقع فيه الجميع في هذا الموضوع… — ابدئي بكسر توقّع.',
  'اقتباس جميل يقول: … — ابدئي باقتباس ملهم مرتبط بالموضوع.',
];

/// عبارات ختامية مؤثرة جاهزة للنسخ.
const List<String> closingPhrases = [
  'في النهاية، تذكّروا جملة واحدة: … — اختمي بجملة واحدة قوية.',
  'الآن دوركم: جرّبوا أول خطوة اليوم… — اختمي بدعوة للعمل.',
  'شكراً لكم على حسن استماعكم، وأنا جاهزة لأسئلتكم 🌸 — خاتمة لطيفة مع فتح باب الأسئلة.',
  'إذا نسيتم كل شيء، تذكّروا هذا فقط: … — اختمي بفكرة واحدة.',
  'العرض انتهى، لكن رحلتكم مع الموضوع تبدأ الآن. — خاتمة ملهمة.',
  'أترككم مع هذا السؤال للتفكير: …؟ — اختمي بسؤال يبقى في الذهن.',
  'كما قال …: … — اختمي باقتباس.',
  'لخّصنا اليوم ثلاث نقاط: … والخطوة التالية بين أيديكم. — خاتمة تلخيصية.',
  'شكراً، وأتمنى أن يكون عرضي قد أفادكم وألهمكم. — خاتمة بسيطة صادقة.',
  'والآن، من لديه أول سؤال؟ — اختمي بفتح النقاش.',
];

/// عناوين جذابة من قوالب مدمجة (تعمل دون مفاتيح ودون اتصال).
List<String> generateOfflineTitles(String topic) {
  return [
    '$topic: دليلك الكامل خطوة بخطوة',
    'أسرار $topic التي لا يخبرك بها أحد',
    'كيف تتقنين $topic في وقت قصير؟',
    '$topic من الصفر إلى الاحتراف',
    'كل ما تحتاجين معرفته عن $topic',
  ];
}

/// قاعدة من قواعد مدقق العرض.
class CheckRule {
  final String title;
  final String description;
  final String tip;

  const CheckRule({
    required this.title,
    required this.description,
    required this.tip,
  });
}

/// قواعد مدقق العرض الذاتي (10 قواعد).
const List<CheckRule> presentationCheckRules = [
  CheckRule(
    title: '6 أسطر كحد أقصى',
    description: 'لا تضعي أكثر من 6 أسطر في الشريحة الواحدة.',
    tip: 'قسّمي المحتوى على شريحتين بدلاً من تكديسه.',
  ),
  CheckRule(
    title: 'خط واضح وكبير',
    description: 'حجم الخط 24 على الأقل للنص و32 للعناوين.',
    tip: 'جرّبي قراءة الشريحة من آخر القاعة.',
  ),
  CheckRule(
    title: 'تباين ألوان قوي',
    description: 'النص داكن على خلفية فاتحة أو العكس.',
    tip: 'تجنبي الأصفر على الأبيض والرمادي الفاتح.',
  ),
  CheckRule(
    title: 'صورة واحدة قوية',
    description: 'صورة واحدة واضحة أفضل من 5 صور صغيرة.',
    tip: 'اختاري صورة تشرح الفكرة لا تزيّن فقط.',
  ),
  CheckRule(
    title: 'لا تقرئي من الشريحة',
    description: 'الشريحة تذكير لا نص للقراءة الحرفية.',
    tip: 'تحدثي للجمهور لا للشاشة.',
  ),
  CheckRule(
    title: 'فكرة واحدة في الشريحة',
    description: 'كل شريحة تحمل فكرة واحدة فقط.',
    tip: 'إذا احتجتِ «وأيضاً» فهذه شريحة جديدة.',
  ),
  CheckRule(
    title: 'تناسق التصميم',
    description: 'نفس الخطوط والألوان في كل الشرائح.',
    tip: 'استخدمي ثيماً واحداً من البداية للنهاية.',
  ),
  CheckRule(
    title: 'أرقام ورسوم بدلاً من نص',
    description: 'الرقم والرسم البياني يُفهمان أسرع من فقرة.',
    tip: 'حوّلي الإحصائيات إلى رسم بياني بسيط.',
  ),
  CheckRule(
    title: 'خاتمة قوية',
    description: 'آخر شريحة تلخّص وتدعو للعمل.',
    tip: 'اختمي بجملة واحدة تبقى في الذاكرة.',
  ),
  CheckRule(
    title: 'تدرّبي على الوقت',
    description: 'تدرّبي على العرض كاملاً ولو مرة واحدة بصوت عالٍ.',
    tip: 'استخدمي مؤقت التدريب في هذا التطبيق ⏱️',
  ),
];

/// يحوّل فقرة نصية إلى نقاط مختصرة صالحة للشرائح (دون اتصال).
/// يقسّم النص إلى جمل، ويقصّر الجملة الطويلة إلى 14 كلمة كحد أقصى.
List<String> textToBullets(String text) {
  final bullets = <String>[];
  for (final line in text.split('\n')) {
    final trimmed = line.trim();
    if (trimmed.isEmpty) continue;
    // قسّم السطر إلى جمل على علامات نهاية الجملة.
    final sentences = trimmed.split(RegExp(r'[.!؟?؛]+'));
    for (final raw in sentences) {
      var sentence = raw.trim().replaceAll(
            RegExp(r'^[\-•\*–—\s]+'),
            '',
          );
      if (sentence.isEmpty) continue;
      // أزلِ كلمات الربط الافتتاحية الشائعة.
      sentence = sentence.replaceFirst(
        RegExp(r'^(أولاً|ثانياً|ثالثاً|في البداية|بعد ذلك|أخيراً)\s+'),
        '',
      );
      final words = sentence.split(RegExp(r'\s+'));
      if (words.length > 14) {
        sentence = '${words.take(14).join(' ')}…';
      }
      bullets.add(sentence);
      if (bullets.length >= 12) return bullets;
    }
  }
  return bullets;
}

/// ——— طريقة العمل الاحترافية ———

/// خطوة في خطة العمل (عنوان + ملاحظة قصيرة).
class PlanStep {
  final String title;
  final String note;

  const PlanStep({required this.title, required this.note});
}

/// بنية قصة للعرض (في معالج خطة العمل).
class StoryStructure {
  final String id;
  final String label;
  final String description;

  const StoryStructure({
    required this.id,
    required this.label,
    required this.description,
  });
}

const List<StoryStructure> storyStructures = [
  StoryStructure(
    id: 'story',
    label: 'قصة كلاسيكية 📖',
    description: 'افتتاحية ← مشكلة ← حل ← خاتمة',
  ),
  StoryStructure(
    id: 'before-after',
    label: 'مقارنة قبل / بعد ⚖️',
    description: 'الوضع الحالي ← التغيير ← الوضع الجديد',
  ),
  StoryStructure(
    id: 'timeline',
    label: 'خط زمني 🕐',
    description: 'البداية ← التطور ← الحاضر ← المستقبل',
  ),
  StoryStructure(
    id: 'qa',
    label: 'أسئلة وأجوبة ❓',
    description: 'سؤال كبير ← إجابة ← أدلة ← أسئلة شائعة',
  ),
];

/// خطة عمل كاملة لعرض تقديمي.
class WorkPlan {
  final String topic;
  final String audience;
  final String message;
  final String structureLabel;
  final List<String> researchPoints;
  final List<PlanStep> slideOutline;
  final List<String> designChoices;
  final List<String> trainingPlan;

  const WorkPlan({
    required this.topic,
    required this.audience,
    required this.message,
    required this.structureLabel,
    required this.researchPoints,
    required this.slideOutline,
    required this.designChoices,
    required this.trainingPlan,
  });

  String toFormattedText() {
    final buffer = StringBuffer();
    buffer.writeln('🧭 خطة عمل: $topic');
    buffer.writeln('الجمهور: $audience');
    buffer.writeln('البنية: $structureLabel');
    buffer.writeln('الرسالة الواحدة: $message');
    buffer.writeln();
    buffer.writeln('🔍 نقاط البحث:');
    for (final p in researchPoints) {
      buffer.writeln('• $p');
    }
    buffer.writeln();
    buffer.writeln('📊 مخطط الشرائح:');
    for (var i = 0; i < slideOutline.length; i++) {
      buffer.writeln(
          '${i + 1}. ${slideOutline[i].title} — ${slideOutline[i].note}');
    }
    buffer.writeln();
    buffer.writeln('🎨 اختيارات التصميم:');
    for (final p in designChoices) {
      buffer.writeln('• $p');
    }
    buffer.writeln();
    buffer.writeln('🎤 خطة التدريب:');
    for (final p in trainingPlan) {
      buffer.writeln('• $p');
    }
    buffer.writeln();
    buffer.writeln('صُنعت بواسطة تطبيق رحاب للعروض التقديمية 🌸');
    return buffer.toString();
  }
}

/// يبني خطة عمل كاملة من إجابات معالج الخطة (دون اتصال).
WorkPlan buildWorkPlan({
  required String topic,
  required String audience,
  required String message,
  required String structureId,
}) {
  final structure = storyStructures.firstWhere(
    (s) => s.id == structureId,
    orElse: () => storyStructures.first,
  );

  final List<PlanStep> outline;
  switch (structure.id) {
    case 'before-after':
      outline = [
        PlanStep(
          title: 'الوضع الحالي',
          note: 'صفي الواقع كما هو اليوم حول $topic.',
        ),
        const PlanStep(
          title: 'المشاكل والتحديات',
          note: 'ما الذي لا يعمل؟ ولماذا يهمّ الجمهور؟',
        ),
        const PlanStep(
          title: 'التغيير المقترح',
          note: 'الحل خطوة بخطوة وبأمثلة عملية.',
        ),
        const PlanStep(
          title: 'الوضع بعد التغيير',
          note: 'كيف ستصبح الأمور أفضل؟ (أرقام/أمثلة).',
        ),
        const PlanStep(
          title: 'الخلاصة ودعوة للعمل',
          note: 'جملة واحدة قوية + أول خطوة للجمهور.',
        ),
      ];
      break;
    case 'timeline':
      outline = [
        const PlanStep(
          title: 'البداية',
          note: 'كيف بدأ الموضوع؟ قصة قصيرة تجذب الانتباه.',
        ),
        const PlanStep(
          title: 'التطور',
          note: 'أهم المحطات التي غيّرت الموضوع.',
        ),
        const PlanStep(
          title: 'الوضع الحالي',
          note: 'أين نحن اليوم؟ أرقام وحقائق.',
        ),
        const PlanStep(
          title: 'المستقبل',
          note: 'إلى أين نتجه؟ وما الفرص القادمة؟',
        ),
        const PlanStep(
          title: 'الخلاصة ودعوة للعمل',
          note: 'جملة واحدة قوية + أول خطوة للجمهور.',
        ),
      ];
      break;
    case 'qa':
      outline = [
        const PlanStep(
          title: 'السؤال الكبير',
          note: 'السؤال الذي يشغل الجمهور حول الموضوع.',
        ),
        const PlanStep(
          title: 'الإجابة المختصرة',
          note: 'الجواب في جملة واحدة واضحة.',
        ),
        const PlanStep(
          title: 'التفاصيل والأدلة',
          note: 'أمثلة وأرقام تدعم الإجابة.',
        ),
        const PlanStep(
          title: 'الأسئلة الشائعة',
          note: 'أكثر 3 أسئلة يتوقعها الجمهور مع إجاباتها.',
        ),
        const PlanStep(
          title: 'الخلاصة ودعوة للعمل',
          note: 'جملة واحدة قوية + أول خطوة للجمهور.',
        ),
      ];
      break;
    default:
      outline = [
        const PlanStep(
          title: 'افتتاحية جذابة',
          note: 'سؤال أو قصة أو إحصائية تخطف الانتباه.',
        ),
        const PlanStep(
          title: 'لماذا يهمّنا الموضوع؟',
          note: 'المشكلة التي يعاني منها الجمهور.',
        ),
        const PlanStep(
          title: 'الحل خطوة بخطوة',
          note: '3 خطوات عملية بأمثلة من الواقع.',
        ),
        const PlanStep(
          title: 'أمثلة عملية',
          note: 'مثال واحد قصير يثبّت الفكرة.',
        ),
        const PlanStep(
          title: 'الخلاصة ودعوة للعمل',
          note: 'جملة واحدة قوية + أول خطوة للجمهور.',
        ),
      ];
  }

  return WorkPlan(
    topic: topic,
    audience: audience,
    message: message,
    structureLabel: structure.label,
    researchPoints: [
      'اجمعي 3 حقائق أو أرقام موثوقة عن $topic.',
      'ابحثي عن مثال واحد من الواقع يشرح $topic.',
      'تأكدي من فهم جمهور ($audience) وما يعرفه مسبقاً.',
      'حددي مصدراً واحداً موثوقاً يمكنك الاستشهاد به.',
    ],
    slideOutline: outline,
    designChoices: [
      'اختاري ثيماً واحداً من معرض الثيمات وطبقيه على كل الشرائح.',
      'خط عنوان كبير وواضح، ونص لا يتجاوز 6 أسطر في الشريحة.',
      'صورة واحدة قوية لكل قسم بدلاً من صور كثيرة صغيرة.',
    ],
    trainingPlan: [
      'تدرّبي على العرض كاملاً بصوت عالٍ مرة واحدة (استخدمي مؤقت التدريب ⏱️).',
      'راجعي الشرائح الأخيرة وتأكدي من الخاتمة.',
      'حضّري إجابات للأسئلة المتوقعة (أداة الأسئلة ❓).',
      'تدرّبي على الافتتاحية والخاتمة مرتين إضافيتين — فهما ما يتذكره الجمهور.',
    ],
  );
}

/// تحليل موضوع/مهمة عرض.
class TaskAnalysis {
  final String audience;
  final String goal;
  final String difficulty;
  final List<String> angles;
  final List<String> structure;
  final List<String> guidingQuestions;

  const TaskAnalysis({
    required this.audience,
    required this.goal,
    required this.difficulty,
    required this.angles,
    required this.structure,
    required this.guidingQuestions,
  });
}

/// تحليل مبسّط دون اتصال: يوجّه المستخدم بأسئلة يجيب عنها بنفسه،
/// مع تخمين أولي من كلمات نص المهمة.
TaskAnalysis analyzeTaskOffline(String taskText) {
  final text = taskText.toLowerCase();
  String audience = 'حدّديه بنفسك — من سيستمع إلى عرضك؟';
  if (text.contains('طلاب') ||
      text.contains('طالبات') ||
      text.contains('جامع') ||
      text.contains('مدرس')) {
    audience = 'يبدو جمهوراً جامعياً/تعليمياً (طلاب أو أساتذة) — تأكدي من ذلك.';
  } else if (text.contains('عميل') ||
      text.contains('شركة') ||
      text.contains('عمل') ||
      text.contains('مدير')) {
    audience = 'يبدو جمهوراً مهنياً (عمل/شركة) — ركّزي على النتائج والفائدة.';
  } else if (text.contains('طفل') || text.contains('أطفال')) {
    audience = 'يبدو جمهوراً من الأطفال — استخدمي لغة بسيطة وصوراً كثيرة.';
  }

  final difficulty = taskText.length > 600
      ? 'يبدو موضوعاً واسعاً — قسّميه إلى 3 أقسام كحد أقصى.'
      : 'موضوع متوسط — مناسب لعرض من 8 إلى 12 شريحة.';

  return TaskAnalysis(
    audience: audience,
    goal: 'حدّدي الهدف في جملة واحدة: ماذا تريدين أن يفعل الجمهور أو يتذكر بعد عرضك؟',
    difficulty: difficulty,
    angles: const [
      'ما المشكلة التي يحلّها موضوعك؟',
      'ما أكثر شيء يفاجئ الجمهور فيه؟',
      'ما المثال العملي الأقوى لديك؟',
      'ما الذي يميّز عرضك عن غيره؟',
    ],
    structure: const [
      'افتتاحية جذابة (سؤال/قصة/إحصائية)',
      'المشكلة — لماذا يهمّ الموضوع؟',
      'الحل — خطوات عملية بأمثلة',
      'الخلاصة — جملة واحدة + دعوة للعمل',
    ],
    guidingQuestions: const [
      'من جمهوري بالضبط؟ وماذا يعرف مسبقاً؟',
      'ما الرسالة الواحدة التي يجب أن يتذكرها؟',
      'ما أصعب نقطة في الموضوع؟ وكيف أبسّطها؟',
      'ما الدليل (رقم/مثال/قصة) الذي يثبت كلامي؟',
      'كم شريحة أحتاج فعلاً؟ (الأقل غالباً أفضل)',
    ],
  );
}

/// قواعد مراجعة الجودة قبل التسليم (8 نقاط).
const List<CheckRule> qualityReviewRules = [
  CheckRule(
    title: 'وضوح الرسالة',
    description: 'هل يفهم الجمهور الرسالة الواحدة من أول نظرة؟',
    tip: 'اكتبي الرسالة في جملة واحدة على شريحة العنوان.',
  ),
  CheckRule(
    title: 'تدفق القصة',
    description: 'هل تنتقل الشرائح بسلاسة من فكرة إلى التالية؟',
    tip: 'اقرئي عناوين الشرائح متتالية — يجب أن تروي قصة.',
  ),
  CheckRule(
    title: 'اتساق التصميم',
    description: 'نفس الخطوط والألوان والثيم في كل الشرائح؟',
    tip: 'راجعي الثيم المختار وطبقيه على الكل.',
  ),
  CheckRule(
    title: 'صحة الأرقام',
    description: 'هل كل رقم وإحصائية صحيحة وموثقة؟',
    tip: 'تحققي من كل رقم من مصدره قبل التسليم.',
  ),
  CheckRule(
    title: 'الإملاء',
    description: 'هل راجعت النصوص إملائياً؟',
    tip: 'اقرئي الشرائح بصوت عالٍ لالتقاط الأخطاء.',
  ),
  CheckRule(
    title: 'التوقيت',
    description: 'هل جرّبت العرض ضمن الوقت المحدد؟',
    tip: 'استخدمي مؤقت التدريب ⏱️ للتأكد.',
  ),
  CheckRule(
    title: 'الشرائح الأخيرة',
    description: 'هل الخاتمة وشريحة الشكر جاهزتان؟',
    tip: 'لا تنهي العرض فجأة — خاتمة قوية تترك أثراً.',
  ),
  CheckRule(
    title: 'النسخة الاحتياطية',
    description: 'هل لديك نسخة احتياطية (USB / هاتف / سحابة)؟',
    tip: 'احتفظي بنسختين على الأقل في مكانين مختلفين.',
  ),
];

/// ——— تحليل العرض الكامل 🔬 ———

/// درجة محور من محاور التحليل (من 100).
class AxisScore {
  final String axis;
  final int score;

  const AxisScore({required this.axis, required this.score});
}

/// تقرير تحليل العرض الكامل (6 محاور + درجات + قوة/ضعف/إصلاح).
class FullAnalysis {
  final String content;
  final String slides;
  final String design;
  final String delivery;
  final String audience;
  final List<AxisScore> scores;
  final List<String> strengths;
  final List<String> weaknesses;
  final List<String> fixes;

  const FullAnalysis({
    required this.content,
    required this.slides,
    required this.design,
    required this.delivery,
    required this.audience,
    required this.scores,
    required this.strengths,
    required this.weaknesses,
    required this.fixes,
  });

  int get overallScore {
    if (scores.isEmpty) return 0;
    final sum = scores.fold<int>(0, (a, s) => a + s.score);
    return (sum / scores.length).round();
  }

  String toFormattedText(String topic) {
    final buffer = StringBuffer();
    buffer.writeln('🔬 تحليل العرض الكامل: $topic');
    buffer.writeln('النتيجة الإجمالية: $overallScore / 100');
    buffer.writeln();
    for (final s in scores) {
      buffer.writeln('${s.axis}: ${s.score} / 100');
    }
    buffer.writeln();
    buffer.writeln('📖 تحليل المحتوى:');
    buffer.writeln(content);
    buffer.writeln();
    buffer.writeln('📊 تحليل كل شريحة:');
    buffer.writeln(slides);
    buffer.writeln();
    buffer.writeln('🎨 تحليل التصميم:');
    buffer.writeln(design);
    buffer.writeln();
    buffer.writeln('🎤 تحليل الإلقاء والوقت:');
    buffer.writeln(delivery);
    buffer.writeln();
    buffer.writeln('👥 تحليل الجمهور:');
    buffer.writeln(audience);
    buffer.writeln();
    buffer.writeln('💪 نقاط القوة:');
    for (final s in strengths) {
      buffer.writeln('• $s');
    }
    buffer.writeln();
    buffer.writeln('⚠️ نقاط الضعف:');
    for (final w in weaknesses) {
      buffer.writeln('• $w');
    }
    buffer.writeln();
    buffer.writeln('🛠️ الإصلاحات المقترحة:');
    for (final f in fixes) {
      buffer.writeln('• $f');
    }
    buffer.writeln();
    buffer.writeln('صُنع بواسطة تطبيق رحاب للعروض التقديمية 🌸');
    return buffer.toString();
  }
}

/// تحليل مبسّط دون اتصال مبني على القواعد المدمجة (يُعلن عنه كتحليل بالقواعد).
/// يقدّر الدرجات من: عدد الشرائح، الوقت المتاح، ونص الشرائح الملصوق.
FullAnalysis analyzePresentationOffline({
  required String topic,
  required String audience,
  required int slideCount,
  required int availableMinutes,
  required String slidesText,
}) {
  // تقدير كمية النص: عدد الأسطر غير الفارغة في النص الملصوق.
  final lines = slidesText
      .split('\n')
      .map((l) => l.trim())
      .where((l) => l.isNotEmpty)
      .toList();
  final avgLinesPerSlide =
      slideCount == 0 ? 0.0 : lines.length / slideCount;

  // المحتوى: موضوع واضح + عدد شرائح معقول.
  var contentScore = 78;
  final contentNotes = <String>[];
  if (topic.trim().length >= 4) {
    contentNotes.add('الموضوع واضح ومحدد: "$topic".');
  }
  if (slideCount >= 5 && slideCount <= 15) {
    contentScore += 6;
    contentNotes.add('عدد الشرائح ($slideCount) مناسب لعرض متوازن.');
  } else if (slideCount > 15) {
    contentScore -= 8;
    contentNotes.add(
        'عدد الشرائح ($slideCount) كبير — الجمهور قد يتعب؛ فكّري في الدمج.');
  } else {
    contentNotes.add('عدد الشرائح قليل — تأكدي أن المحتوى يغطي الموضوع.');
  }
  contentNotes.add(
      'تأكدي من بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة قوية.');
  contentNotes.add(
      'أضيفي مثالاً واحداً أو رقماً موثوقاً في كل قسم ليثبت كلامك.');

  // الشرائح: كمية النص في الشريحة (حد 6 أسطر).
  var slidesScore = 80;
  final slidesNotes = <String>[];
  if (lines.isEmpty) {
    slidesScore = 70;
    slidesNotes.add(
        'لم تلصقي نص الشرائح — الصقي عناوين/نصوص الشرائح ليحلّل التطبيق كمية النص بدقة.');
    slidesNotes.add('القاعدة الذهبية: 6 أسطر كحد أقصى في الشريحة الواحدة.');
  } else if (avgLinesPerSlide <= 6) {
    slidesScore += 8;
    slidesNotes.add(
        'كمية النص جيدة: متوسط ${avgLinesPerSlide.toStringAsFixed(1)} سطر في الشريحة (الحد 6).');
  } else {
    slidesScore -= 15;
    slidesNotes.add(
        'كمية النص مرتفعة: متوسط ${avgLinesPerSlide.toStringAsFixed(1)} سطر في الشريحة — قسّمي الشرائح المزدحمة.');
  }
  slidesNotes.add('عنوان كل شريحة يجب أن يخبر بفكرتها في سطر واحد.');
  slidesNotes.add('الشرائح تُروى لا تُقرأ: تحدثي للجمهور لا للشاشة.');

  // التصميم: لا يمكن فحصه دون رؤية الشرائح — درجة محايدة مع قواعد.
  const designScore = 70;
  const designText =
      'لا يمكن فحص التصميم دون رؤية الشرائح نفسها — راجعي هذه القواعد بنفسك: ثيم واحد لكل الشرائح، نص داكن على خلفية فاتحة (أو العكس)، خط العنوان 32 والنص 24 على الأقل، وصورة واحدة قوية لكل قسم بدلاً من صور كثيرة صغيرة.';

  // الإلقاء والوقت: الوقت الكلي مقابل المتاح (بافتراض دقيقتين للشريحة).
  final expectedMinutes = slideCount * 2;
  var deliveryScore = 80;
  final deliveryNotes = <String>[];
  if (availableMinutes <= 0) {
    deliveryNotes.add('حددي الوقت المتاح ليحلّل التطبيق التوقيت بدقة.');
  } else if (expectedMinutes <= availableMinutes) {
    deliveryScore += 8;
    deliveryNotes.add(
        'التوقيت مناسب: $slideCount شريحة × دقيقتين ≈ $expectedMinutes دقيقة، والمتاح $availableMinutes دقيقة.');
  } else {
    deliveryScore -= 15;
    deliveryNotes.add(
        'العرض أطول من المتاح: $slideCount شريحة تحتاج ≈ $expectedMinutes دقيقة، والمتاح $availableMinutes دقيقة — قلّلي الشرائح أو سرّعي الإيقاع.');
  }
  deliveryNotes.add(
      'تدرّبي بصوت عالٍ مرة واحدة على الأقل، وانتقلي بين الشرائح بانتقالات بسيطة (تلاشي/ظهور).');

  // الجمهور.
  const audienceScore = 76;
  final audienceText =
      'عرضك موجّه إلى جمهور «$audience» — تأكدي أن اللغة والأمثلة تناسبه. الأسئلة المتوقعة: ما الفكرة الرئيسية؟ ولماذا يهمّنا الموضوع؟ وكيف نطبّقه؟ النقاط التي قد يصعب فهمها: المصطلحات الجديدة والأرقام دون مثال — اشرحي كل مصطلح بجملة واحدة ومثال واحد.';

  final strengths = <String>[
    if (topic.trim().length >= 4) 'موضوع واضح ومحدد.',
    if (slideCount >= 5 && slideCount <= 15) 'عدد شرائح متوازن.',
    if (lines.isNotEmpty && avgLinesPerSlide <= 6)
      'كمية نص مناسبة في الشرائح.',
    if (availableMinutes > 0 && expectedMinutes <= availableMinutes)
      'التوقيت ضمن المتاح.',
    'لديك بنية واضحة للعمل عليها.',
  ];
  final weaknesses = <String>[
    if (slideCount > 15) 'عدد شرائح كبير قد يُتعب الجمهور.',
    if (lines.isNotEmpty && avgLinesPerSlide > 6)
      'شرائح مزدحمة بالنص (متوسط ${avgLinesPerSlide.toStringAsFixed(1)} سطر).',
    if (availableMinutes > 0 && expectedMinutes > availableMinutes)
      'الوقت المتوقع يتجاوز المتاح.',
    if (lines.isEmpty) 'لم يُفحص نص الشرائح (لم يُلصق نص).',
    'التصميم لم يُفحص بصرياً — راجعيه بنفسك بالقواعد.',
  ];
  final fixes = <String>[
    if (slideCount > 15)
      'ادمجي الشرائح المتشابهة حتى يصبح العدد 15 كحد أقصى.',
    if (lines.isNotEmpty && avgLinesPerSlide > 6)
      'قسّمي كل شريحة مزدحمة إلى شريحتين، واحذفي الأسطر الزائدة.',
    if (availableMinutes > 0 && expectedMinutes > availableMinutes)
      'احذفي شريحتين على الأقل أو قلّلي وقت الشريحة إلى دقيقة ونصف.',
    if (lines.isEmpty)
      'الصقي نص الشرائح في حقل النص وأعيدي التحليل لفحص أدق.',
    'طبّقي ثيماً واحداً، وخطاً كبيراً، وصورة واحدة قوية لكل قسم.',
    'تدرّبي مرة بصوت عالٍ بمؤقت التدريب ⏱️ قبل يوم العرض.',
  ];

  return FullAnalysis(
    content: contentNotes.join('\n'),
    slides: slidesNotes.join('\n'),
    design: designText,
    delivery: deliveryNotes.join('\n'),
    audience: audienceText,
    scores: [
      AxisScore(axis: 'المحتوى', score: contentScore.clamp(0, 100)),
      AxisScore(axis: 'الشرائح', score: slidesScore.clamp(0, 100)),
      AxisScore(axis: 'التصميم', score: designScore),
      AxisScore(axis: 'الإلقاء والوقت', score: deliveryScore.clamp(0, 100)),
      AxisScore(axis: 'الجمهور', score: audienceScore),
    ],
    strengths: strengths,
    weaknesses: weaknesses,
    fixes: fixes,
  );
}
