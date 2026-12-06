import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rihabpresentations/ai_service.dart';
import 'package:rihabpresentations/course_data.dart';
import 'package:rihabpresentations/main.dart';
import 'package:rihabpresentations/prompts_data.dart';
import 'package:rihabpresentations/templates_data.dart';
import 'package:rihabpresentations/themes_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('دورة PowerPoint تحتوي فصولاً ودروساً', () {
    expect(powerPointCourse.length, 8);
    expect(totalLessons, greaterThan(20));
    for (final chapter in powerPointCourse) {
      expect(chapter.lessons.isNotEmpty, true);
      for (final lesson in chapter.lessons) {
        expect(lesson.explanation.isNotEmpty, true);
        expect(lesson.keyPoints.isNotEmpty, true);
        expect(lesson.exercise.isNotEmpty, true);
      }
    }
  });

  test('الثيمات 11 ثيماً على الأقل بألوان مختلفة', () {
    expect(presentationThemes.length, greaterThanOrEqualTo(11));
    final ids = presentationThemes.map((t) => t.id).toSet();
    expect(ids.length, presentationThemes.length);
    for (final theme in presentationThemes) {
      expect(theme.name.isNotEmpty, true);
      expect(theme.bestFor.isNotEmpty, true);
    }
  });

  test('قوالب التخطيطات 10 وأزواج الخطوط 6', () {
    expect(slideLayouts.length, 10);
    expect(fontColorPairs.length, 6);
  });

  test('مكتبة النصوص الجاهزة 10 نصوص والصيغة الذهبية 6 خطوات', () {
    expect(readyPrompts.length, 10);
    expect(goldenFormula.length, 6);
    expect(promptExamples.length, 3);
  });

  test('تحليل رد الذكاء إلى شرائح منظمة', () {
    const sample = '''
الشريحة 1: العنوان
التخطيط: عنوان
• نقطة أولى
• نقطة ثانية
المحتوى البصري: صورة تعبيرية
نصيحة تصميم: اتركي فراغاً كافياً
ملاحظات المتحدث: رحبي بالجمهور

الشريحة 2: المشكلة
التخطيط: نقاط
• المشكلة الأولى
المحتوى البصري: أيقونة حزينة
نصيحة تصميم: لون واحد مميز
ملاحظات المتحدث: اشرحي المشكلة
''';
    final slides = parseGeneratedSlides(sample);
    expect(slides.length, 2);
    expect(slides[0].title, 'العنوان');
    expect(slides[0].points.length, 2);
    expect(slides[0].layout, 'عنوان');
    expect(slides[0].visual, 'صورة تعبيرية');
    expect(slides[1].title, 'المشكلة');
  });

  test('تنسيق العرض الكامل كنص', () {
    const slides = [
      GeneratedSlide(
        title: 'العنوان',
        points: ['نقطة 1'],
        layout: 'عنوان',
        visual: 'صورة',
        designTip: 'نصيحة',
        speakerNote: 'ملاحظة',
      ),
    ];
    final text = formatFullPresentation(
      topic: 'موضوع تجريبي',
      themeName: 'وردي أنثوي 🌸',
      slides: slides,
    );
    expect(text.contains('موضوع تجريبي'), true);
    expect(text.contains('الشريحة 1: العنوان'), true);
  });

  test('المولّد دون اتصال يبني مخططاً كاملاً بعدد الشرائح المطلوب', () {
    final slides = generateOfflineOutline(
      topic: 'الطاقة الشمسية',
      slideCount: 8,
      audience: 'جامعي',
      themeName: 'وردي أنثوي 🌸',
    );
    expect(slides.length, 8);
    expect(slides.first.layout, 'عنوان');
    expect(slides.first.title, 'الطاقة الشمسية');
    expect(slides.last.title, contains('الخلاصة'));
    for (final slide in slides) {
      expect(slide.title.isNotEmpty, true);
      expect(slide.points.isNotEmpty, true);
    }
    // الحد الأدنى: 3 شرائح (افتتاحية + مشكلة + خاتمة).
    expect(generateOfflineOutline(
      topic: 'موضوع',
      slideCount: 3,
      audience: 'عام',
      themeName: 'وردي',
    ).length, 3);
  });

  test('إعدادات الذكاء ترحّل المفتاح القديم إلى قائمة المفاتيح', () async {
    SharedPreferences.setMockInitialValues({
      'gemini_api_key': 'test-key-123',
    });
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    expect(settings.keys[AiProvider.gemini], contains('test-key-123'));
    expect(settings.preferred, AiProvider.gemini);
    expect(settings.hasAnyKey, true);
    // بلا مفاتيح إطلاقاً.
    SharedPreferences.setMockInitialValues({});
    final emptyPrefs = await SharedPreferences.getInstance();
    final empty = await AiSettings.load(emptyPrefs);
    expect(empty.hasAnyKey, false);
  });

  testWidgets('التطبيق يفتح على شاشة القفل أولاً', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RihabApp());
    await tester.pumpAndSettle();
    // شاشة القفل: عنوان التطبيق وحقل كلمة المرور وزر الدخول.
    expect(find.textContaining('رحاب للعروض التقديمية'), findsWidgets);
    expect(find.text('كلمة المرور'), findsOneWidget);
    expect(find.text('دخول ✨'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
  });
}
