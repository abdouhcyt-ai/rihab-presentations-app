import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rihabpresentations/ai_service.dart';
import 'package:rihabpresentations/course_data.dart';
import 'package:rihabpresentations/main.dart';
import 'package:rihabpresentations/prompts_data.dart';
import 'package:rihabpresentations/templates_data.dart';
import 'package:rihabpresentations/themes_data.dart';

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
