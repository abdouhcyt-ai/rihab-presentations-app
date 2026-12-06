// قوالب تخطيطات الشرائح الجاهزة بأسلوب Canva + اقتراحات أزواج الخطوط والألوان.

class SlideLayout {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final String structure;
  final String example;
  final String bestFor;

  const SlideLayout({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.structure,
    required this.example,
    required this.bestFor,
  });
}

const List<SlideLayout> slideLayouts = [
  SlideLayout(
    id: 'title',
    name: 'شريحة العنوان',
    emoji: '👑',
    description: 'أول شريحة في عرضك: عنوان كبير وجذاب مع عنوان فرعي واسمك.',
    structure: 'عنوان كبير في المنتصف + عنوان فرعي تحته + اسم المقدّم والتاريخ في الأسفل',
    example: '«الطاقة المتجددة» — مستقبل نظيف لكوكبنا • تقديم: رحاب • 2026',
    bestFor: 'بداية أي عرض',
  ),
  SlideLayout(
    id: 'agenda',
    name: 'شريحة الفهرس',
    emoji: '📋',
    description: 'تعرض أقسام عرضك في نقاط مرقّمة ليعرف الجمهور الطريق.',
    structure: 'عنوان «محتويات العرض» + 4 إلى 6 أقسام مرقّمة بأيقونة لكل قسم',
    example: '1- المقدمة  2- المشكلة  3- الحل  4- النتائج  5- الخاتمة',
    bestFor: 'بعد شريحة العنوان',
  ),
  SlideLayout(
    id: 'comparison',
    name: 'شريحة مقارنة',
    emoji: '⚖️',
    description: 'عمودان متقابلان لمقارنة فكرتين أو خيارين بوضوح.',
    structure: 'عنوان في الأعلى + عمودان (لكل عمود عنوان ونقاط) + خط فاصل في المنتصف',
    example: 'التعلم التقليدي × التعلم الإلكتروني: التكلفة، الوقت، التفاعل...',
    bestFor: 'المقارنات والاختيارات',
  ),
  SlideLayout(
    id: 'timeline',
    name: 'شريحة خط زمني',
    emoji: '⏳',
    description: 'أحداث مرتبة زمنياً على خط أفقي أو عمودي مع نقاط وتواريخ.',
    structure: 'خط أفقي + نقاط دائرية + تاريخ وجملة واحدة تحت كل نقطة',
    example: '2023: الفكرة • 2024: التجربة • 2025: الإطلاق • 2026: التوسع',
    bestFor: 'التاريخ والخطط والمراحل',
  ),
  SlideLayout(
    id: 'quote',
    name: 'شريحة اقتباس',
    emoji: '💬',
    description: 'اقتباس ملهم بخط كبير وعلامات تنصيص، يمنح العرض لحظة تأمل.',
    structure: 'علامة تنصيص كبيرة + الاقتباس بخط كبير + اسم القائل تحته',
    example: '«أفضل طريقة للتنبؤ بالمستقبل هي صنعه» — أبراهام لينكولن',
    bestFor: 'وسط العرض أو قبل الخاتمة',
  ),
  SlideLayout(
    id: 'stats',
    name: 'شريحة أرقام وإحصائيات',
    emoji: '📊',
    description: 'أرقام كبيرة بارزة مع وصف قصير تحت كل رقم.',
    structure: '3 أو 4 أرقام كبيرة موزعة بالتساوي + وصف قصير تحت كل رقم',
    example: '85% رضا المستخدمين • 1200 مستفيد • 40 ساعة تدريب',
    bestFor: 'النتائج والإنجازات',
  ),
  SlideLayout(
    id: 'imagetext',
    name: 'شريحة صورة + نص',
    emoji: '🖼️',
    description: 'صورة كبيرة في جهة ونص مختصر في الجهة الأخرى.',
    structure: 'صورة تشغل نصف الشريحة + عنوان ونقطتان في النصف الآخر',
    example: 'صورة منتجك + «لماذا يختاره الناس؟» ونقطتان',
    bestFor: 'شرح فكرة بصورة',
  ),
  SlideLayout(
    id: 'section',
    name: 'شريحة فاصل بين الأقسام',
    emoji: '🚪',
    description: 'شريحة بسيطة تعلن بداية قسم جديد من العرض.',
    structure: 'رقم القسم + عنوان القسم بخط كبير + جملة تمهيدية قصيرة',
    example: 'القسم الثاني — الحل: كيف نصل إلى هدفنا؟',
    bestFor: 'الانتقال بين أقسام العرض',
  ),
  SlideLayout(
    id: 'team',
    name: 'شريحة الفريق',
    emoji: '👥',
    description: 'أعضاء الفريق مع صورهم وأدوارهم في بطاقات متساوية.',
    structure: '3 أو 4 بطاقات متساوية: صورة دائرية + الاسم + الدور',
    example: 'رحاب — التصميم • سارة — المحتوى • ليلى — التقديم',
    bestFor: 'التعريف بالفريق',
  ),
  SlideLayout(
    id: 'thanks',
    name: 'شريحة الشكر',
    emoji: '🙏',
    description: 'ختام لطيف مع شكر ودعوة للأسئلة وبيانات التواصل.',
    structure: '«شكراً لحسن استماعكم» بخط كبير + «هل من أسئلة؟» + بريدك أو حسابك',
    example: 'شكراً لكم 🌸 هل من أسئلة؟ • rahab@example.com',
    bestFor: 'نهاية أي عرض',
  ),
];

/// أزواج خطوط وألوان متناسقة (بأسلوب Canva).
class FontColorPair {
  final String name;
  final String emoji;
  final String headingFont;
  final String bodyFont;
  final String colors;
  final String mood;

  const FontColorPair({
    required this.name,
    required this.emoji,
    required this.headingFont,
    required this.bodyFont,
    required this.colors,
    required this.mood,
  });
}

const List<FontColorPair> fontColorPairs = [
  FontColorPair(
    name: 'وردي رقيق',
    emoji: '🌸',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'وردي #EC407A + لافندر #B39DDB + ذهبي خفيف #D4AF37',
    mood: 'أنثوي وناعم — عروض شخصية وتعليمية',
  ),
  FontColorPair(
    name: 'أكاديمي رصين',
    emoji: '🎓',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'كحلي #1B3A5C + ذهبي #C9A227 + رمادي فاتح',
    mood: 'جامعي ورسمي — مشاريع تخرج ومحاضرات',
  ),
  FontColorPair(
    name: 'تقني عصري',
    emoji: '💻',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'سماوي #00ACC1 + كحلي داكن #0F2027 + أبيض',
    mood: 'عصري وذكي — تقنية وبرمجة',
  ),
  FontColorPair(
    name: 'طبيعي هادئ',
    emoji: '🌿',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'أخضر #43A047 + بيج #EFEBE9 + أبيض',
    mood: 'هادئ وطبيعي — صحة وبيئة',
  ),
  FontColorPair(
    name: 'فاخر ذهبي',
    emoji: '✨',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'ذهبي #D4AF37 + أسود #1A1A1A + بيج فاتح',
    mood: 'فخامة وأناقة — مناسبات رسمية',
  ),
  FontColorPair(
    name: 'مرح للأطفال',
    emoji: '🧒',
    headingFont: 'Tajawal Bold',
    bodyFont: 'Tajawal Regular',
    colors: 'برتقالي #FF7043 + أصفر #FFD54F + سماوي #4FC3F7',
    mood: 'مرح وملوّن — تعليم الأطفال',
  ),
];
