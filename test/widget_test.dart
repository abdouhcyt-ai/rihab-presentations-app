import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rihabpresentations/ai_service.dart';
import 'package:rihabpresentations/course_data.dart';
import 'package:rihabpresentations/main.dart';
import 'package:rihabpresentations/prompts_data.dart';
import 'package:rihabpresentations/templates_data.dart';
import 'package:rihabpresentations/themes_data.dart';
import 'package:rihabpresentations/tools_data.dart';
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

  test('مولّد لوحات الألوان: 5 لوحات × 5 ألوان مع رموز HEX صحيحة', () {
    final palettes = generateColorPalettes(const Color(0xFFEC407A));
    expect(palettes.length, 5);
    final names = palettes.map((p) => p.name).toSet();
    expect(names.length, 5);
    for (final palette in palettes) {
      expect(palette.colors.length, 5);
      expect(palette.description.isNotEmpty, true);
      for (final color in palette.colors) {
        expect(RegExp(r'^#[0-9A-F]{6}$').hasMatch(colorToHex(color)), true);
      }
    }
    expect(colorToHex(const Color(0xFFEC407A)), '#EC407A');
  });

  test('حاسبة وقت العرض: 10 شرائح × دقيقتين = 20 دقيقة وتقسيم صحيح', () {
    final plan = calculatePresentationTime(slideCount: 10, minutesPerSlide: 2.0);
    expect(plan.totalMinutes, 20);
    expect(plan.introMinutes, 2);
    expect(plan.bodyMinutes, 14);
    expect(plan.conclusionMinutes, 2);
    expect(plan.qaMinutes, 2);
    expect(
      plan.introMinutes +
          plan.bodyMinutes +
          plan.conclusionMinutes +
          plan.qaMinutes,
      plan.totalMinutes,
    );
    expect(plan.advice.isNotEmpty, true);
  });

  test('قائمة التحقق 10 مهام والموارد 5 روابط https', () {
    expect(preShowChecklist.length, 10);
    expect(preShowChecklist.map((c) => c.text).toSet().length, 10);
    expect(freeResources.length, 5);
    for (final r in freeResources) {
      expect(r.url.startsWith('https://'), true);
      expect(r.name.isNotEmpty, true);
      expect(r.description.isNotEmpty, true);
    }
    expect(freeResources.map((r) => r.url).toSet().length, 5);
  });

  test('الأسئلة العامة 8 أسئلة والعناوين دون اتصال 5 عناوين', () {
    const topic = 'الطاقة الشمسية';
    final questions = genericExpectedQuestions(topic);
    expect(questions.length, 8);
    for (final qa in questions) {
      expect(qa.question.isNotEmpty, true);
      expect(qa.answer.isNotEmpty, true);
    }
    final titles = generateOfflineTitles(topic);
    expect(titles.length, 5);
    for (final title in titles) {
      expect(title.contains(topic), true);
    }
    expect(openingPhrases.length, 10);
    expect(closingPhrases.length, 10);
  });

  test('تحليل أزواج سؤال/إجابة من نص الذكاء', () {
    const sample = '''
سؤال: ما الفكرة الرئيسية؟
إجابة: الفكرة هي التبسيط.

سؤال: لماذا هذا الموضوع؟
إجابة: لأنه يهم الجمهور.
''';
    final items = parseQaPairs(sample);
    expect(items.length, 2);
    expect(items[0].question, 'ما الفكرة الرئيسية؟');
    expect(items[0].answer, contains('التبسيط'));
    expect(items[1].question, 'لماذا هذا الموضوع؟');
    expect(parseQaPairs('نص بلا أسئلة'), isEmpty);
  });

  test('محوّل النص إلى نقاط: جمل قصيرة ومقتصرة', () {
    const text =
        'الطاقة الشمسية مصدر نظيف ومتجدد للطاقة. تقلل الاعتماد على الوقود الأحفوري. تحافظ على البيئة للأجيال القادمة.';
    final bullets = textToBullets(text);
    expect(bullets.length, 3);
    expect(bullets[0], contains('الطاقة الشمسية'));
    expect(textToBullets(''), isEmpty);
    const longSentence =
        'هذه جملة طويلة جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً جداً';
    final cut = textToBullets(longSentence);
    expect(cut.length, 1);
    expect(cut.first.split(' ').length, lessThanOrEqualTo(14));
    expect(cut.first.endsWith('…'), true);
  });

  test('قواعد مدقق العرض 10 وقواعد مراجعة الجودة 8', () {
    expect(presentationCheckRules.length, 10);
    expect(qualityReviewRules.length, 8);
    expect(
      presentationCheckRules.map((r) => r.title).toSet().length,
      10,
    );
    expect(qualityReviewRules.map((r) => r.title).toSet().length, 8);
    for (final rule in [
      ...presentationCheckRules,
      ...qualityReviewRules,
    ]) {
      expect(rule.description.isNotEmpty, true);
      expect(rule.tip.isNotEmpty, true);
    }
  });

  test('معالج خطة العمل يبني خطة كاملة لكل بنية', () {
    for (final structure in storyStructures) {
      final plan = buildWorkPlan(
        topic: 'الطاقة الشمسية',
        audience: 'جامعي',
        message: 'الطاقة الشمسية أرخص وأنظف مما تظن.',
        structureId: structure.id,
      );
      expect(plan.topic, 'الطاقة الشمسية');
      expect(plan.message.contains('الطاقة الشمسية'), true);
      expect(plan.slideOutline.length, 5);
      expect(plan.researchPoints.length, 4);
      expect(plan.designChoices.length, 3);
      expect(plan.trainingPlan.length, 4);
      final text = plan.toFormattedText();
      expect(text.contains('نقاط البحث'), true);
      expect(text.contains('مخطط الشرائح'), true);
      expect(text.contains('خطة التدريب'), true);
    }
    expect(storyStructures.length, 4);
  });

  test('تحليل العرض دون اتصال: درجات 0-100 ونقاط قوة وإصلاحات', () {
    final analysis = analyzePresentationOffline(
      topic: 'الطاقة الشمسية',
      audience: 'جامعي',
      slideCount: 10,
      availableMinutes: 20,
      slidesText: 'الشريحة 1: العنوان\nالشريحة 2: المشكلة\nالشريحة 3: الحل',
    );
    expect(analysis.scores.length, 5);
    for (final s in analysis.scores) {
      expect(s.score >= 0 && s.score <= 100, true);
    }
    expect(
      analysis.overallScore >= 0 && analysis.overallScore <= 100,
      true,
    );
    expect(analysis.strengths.isNotEmpty, true);
    expect(analysis.fixes.isNotEmpty, true);
    expect(analysis.toFormattedText('الطاقة الشمسية'), contains('100'));

    // عرض أطول من المتاح يظهر في نقاط الضعف.
    final tight = analyzePresentationOffline(
      topic: 'موضوع',
      audience: 'عام',
      slideCount: 20,
      availableMinutes: 10,
      slidesText: '',
    );
    expect(tight.weaknesses.isNotEmpty, true);
  });

  test('تحليل تقرير الذكاء المنظم إلى محاور ودرجات', () {
    const sample = '''
تحليل المحتوى:
الرسالة واضحة والافتتاحية قوية.

تحليل الشرائح:
العناوين جيدة والنص ضمن الحد.

تحليل التصميم:
الألوان متناسقة.

تحليل الإلقاء والوقت:
الوقت مناسب للشرائح.

تحليل الجمهور:
العرض مناسب للجمهور الجامعي.

النقاط:
قوة: افتتاحية جذابة.
قوة: أمثلة عملية.
ضعف: شرائح مزدحمة.
إصلاح: قسّمي الشريحة المزدحمة إلى شريحتين.

الدرجات:
المحتوى: 85
الشرائح: 70
التصميم: 80
الإلقاء والوقت: 90
الجمهور: 82
''';
    final parsed = parseFullAnalysis(sample);
    expect(parsed.content, contains('الرسالة واضحة'));
    expect(parsed.design, contains('الألوان متناسقة'));
    expect(parsed.strengths.length, 2);
    expect(parsed.weaknesses.length, 1);
    expect(parsed.fixes.length, 1);
    expect(parsed.fixes.first, contains('قسّمي'));
    expect(parsed.scores.firstWhere((s) => s.axis == 'المحتوى').score, 85);
    expect(parsed.scores.firstWhere((s) => s.axis == 'الشرائح').score, 70);
    expect(parsed.overallScore, 81);
  });

  test('تحليل المهمة دون اتصال يوجّه بأسئلة', () {
    final analysis = analyzeTaskOffline(
      'قدّم عرضاً عن الطاقة الشمسية لطلاب الجامعة خلال 15 دقيقة',
    );
    expect(analysis.audience.contains('جامعي'), true);
    expect(analysis.angles.length, 4);
    expect(analysis.structure.length, 4);
    expect(analysis.guidingQuestions.length, 5);
  });
}
