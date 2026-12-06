// شاشة الذكاء الاصطناعي — توليد عرض كامل بضغطة واحدة بأسلوب Gamma:
// الخطوة 1: الموضوع وعدد الشرائح والجمهور.
// الخطوة 2: اختيار ثيم احترافي من معرض الثيمات.
// الخطوة 3: التوليد وعرض العرض كاملاً شريحة بشريحة مع النسخ والمشاركة.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import '../ai_service.dart';
import '../themes_data.dart';
import '../ui_kit.dart';

const List<String> _audiences = ['جامعي', 'عمل', 'تعليمي', 'شخصي', 'أطفال', 'عام'];

class AiScreen extends StatefulWidget {
  final String? initialTopic;
  final String? initialAudience;
  final int? initialSlideCount;
  final String? initialThemeId;
  final String? initialCustomPrompt;

  const AiScreen({
    super.key,
    this.initialTopic,
    this.initialAudience,
    this.initialSlideCount,
    this.initialThemeId,
    this.initialCustomPrompt,
  });

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  int _step = 0;
  final _topicController = TextEditingController();
  final _customPromptController = TextEditingController();
  int _slideCount = 8;
  String _audience = 'جامعي';
  PresentationTheme _theme = defaultTheme;
  bool _generating = false;
  String? _error;
  List<GeneratedSlide>? _slides;
  String? _generatedTopic;
  String _providerLabel = 'Gemini';
  String? _switchNote;

  @override
  void initState() {
    super.initState();
    _loadPreferredProvider();
    if (widget.initialTopic != null) {
      _topicController.text = widget.initialTopic!;
    }
    if (widget.initialAudience != null &&
        _audiences.contains(widget.initialAudience)) {
      _audience = widget.initialAudience!;
    }
    if (widget.initialSlideCount != null) {
      _slideCount = widget.initialSlideCount!.clamp(3, 15);
    }
    if (widget.initialThemeId != null) {
      _theme = themeById(widget.initialThemeId!);
    }
    if (widget.initialCustomPrompt != null) {
      _customPromptController.text = widget.initialCustomPrompt!;
    }
  }

  @override
  void dispose() {
    _topicController.dispose();
    _customPromptController.dispose();
    super.dispose();
  }

  Future<void> _loadPreferredProvider() async {
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    if (mounted) {
      setState(() => _providerLabel = settings.preferred.label);
    }
  }

  Future<void> _generate() async {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      setState(() => _error = 'اكتبي موضوع العرض أولاً 🌸');
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    setState(() {
      _generating = true;
      _error = null;
      _slides = null;
      _switchNote = null;
      _providerLabel = settings.preferred.label;
    });
    try {
      // التدوير التلقائي: مفاتيح المزود المفضل، ثم المزودين الآخرين،
      // ثم مخطط دون اتصال كملاذ أخير — التوليد لا يتوقف أبداً.
      final result = await generatePresentationWithFallback(
        settings: settings,
        topic: topic,
        slideCount: _slideCount,
        audience: _audience,
        themeName: _theme.name,
        themeColors:
            'رئيسي ${_theme.primary.value.toRadixString(16)}، ثانوي ${_theme.accent.value.toRadixString(16)}',
        customPrompt: _customPromptController.text.trim().isEmpty
            ? null
            : _customPromptController.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _slides = result.slides;
        _generatedTopic = topic;
        _generating = false;
        _providerLabel = result.providerLabel;
        _switchNote = result.note;
        _step = 2;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _generating = false;
        _error = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void _reset() {
    setState(() {
      _step = 0;
      _slides = null;
      _error = null;
      _generatedTopic = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('✨ الذكاء الاصطناعي لصنع العروض'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        children: [
          _stepsIndicator(),
          const SizedBox(height: 16),
          if (_step == 0) _stepOne() else if (_step == 1) _stepTwo() else _stepThree(),
        ],
      ),
    );
  }

  Widget _stepsIndicator() {
    const labels = ['الموضوع', 'الثيم', 'العرض'];
    return Row(
      children: List.generate(3, (i) {
        final active = _step >= i;
        final done = _step > i || (_step == 2 && i == 2);
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (i > 0)
                    Expanded(
                      child: Container(
                        height: 3,
                        color: _step >= i
                            ? RihabColors.pink
                            : const Color(0xFFF0D6DE),
                      ),
                    ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: active ? RihabColors.pinkGradient : null,
                      color: active ? null : const Color(0xFFF0D6DE),
                    ),
                    child: Center(
                      child: done
                          ? const Icon(Icons.check, color: Colors.white, size: 18)
                          : Text(
                              '${i + 1}',
                              style: TextStyle(
                                color: active
                                    ? Colors.white
                                    : RihabColors.textMuted,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                  if (i < 2)
                    Expanded(
                      child: Container(
                        height: 3,
                        color: _step > i
                            ? RihabColors.pink
                            : const Color(0xFFF0D6DE),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                labels[i],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                  color: active
                      ? RihabColors.pink
                      : RihabColors.textMuted,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  /// مؤشر صغير يظهر المزود الحالي المستخدم.
  Widget _providerChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: RihabColors.pinkBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.auto_awesome, size: 15, color: RihabColors.pink),
          const SizedBox(width: 6),
          Text(
            'المزود الحالي: $_providerLabel',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: RihabColors.pink,
            ),
          ),
        ],
      ),
    );
  }

  /// لافتة لطيفة عند التبديل التلقائي لمزود أو مولّد آخر.
  Widget _switchNoteBanner() {
    if (_switchNote == null) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Text(
        _switchNote!,
        style: const TextStyle(
          color: Color(0xFF92400E),
          fontSize: 13,
          height: 1.7,
        ),
      ),
    );
  }

  Widget _stepOne() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: '🌸 الخطوة 1: ما موضوع عرضك؟',
          subtitle: 'اكتبي الموضوع وحددي الجمهور وعدد الشرائح',
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _topicController,
          decoration: InputDecoration(
            hintText: 'مثال: الطاقة الشمسية في الجزائر',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFF0D6DE)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFF0D6DE)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: RihabColors.pink, width: 2),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          '👥 الجمهور',
          style: TextStyle(fontWeight: FontWeight.bold, color: RihabColors.textDark),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _audiences.map((a) {
            final selected = _audience == a;
            return ChoiceChip(
              label: Text(a),
              selected: selected,
              onSelected: (_) => setState(() => _audience = a),
              selectedColor: RihabColors.pink,
              labelStyle: TextStyle(
                color: selected ? Colors.white : RihabColors.textDark,
                fontWeight: FontWeight.bold,
              ),
              backgroundColor: Colors.white,
              side: const BorderSide(color: Color(0xFFF0D6DE)),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              '🔢 عدد الشرائح',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: RihabColors.textDark,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: RihabColors.pinkBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$_slideCount شرائح',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: RihabColors.pink,
                ),
              ),
            ),
          ],
        ),
        Slider(
          value: _slideCount.toDouble(),
          min: 3,
          max: 15,
          divisions: 12,
          activeColor: RihabColors.pink,
          inactiveColor: const Color(0xFFF0D6DE),
          onChanged: (v) => setState(() => _slideCount = v.round()),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _customPromptController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText:
                'نص مخصّص (اختياري): الصقي هنا نصاً قوياً من «صانع النص القوي» 💗',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFF0D6DE)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFF0D6DE)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: RihabColors.pink, width: 2),
            ),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _error!,
              style: TextStyle(color: Colors.red.shade700, height: 1.6),
            ),
          ),
        ],
        const SizedBox(height: 14),
        _providerChip(),
        const Text(
          'بدون مفتاح؟ أضيفي مفتاحاً مجانياً من الإعدادات (Gemini أو Groq أو OpenRouter) — وإن تعذّرت كل المزودات ينشئ التطبيق مخططاً دون اتصال 🌸',
          style: TextStyle(
            fontSize: 12,
            color: RihabColors.textMuted,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: GradientButton(
            label: 'التالي: اختيار الثيم 🎨',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              if (_topicController.text.trim().isEmpty) {
                setState(() => _error = 'اكتبي موضوع العرض أولاً 🌸');
                return;
              }
              setState(() {
                _error = null;
                _step = 1;
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _stepTwo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: '🎨 الخطوة 2: اختاري ثيماً احترافياً',
          subtitle: 'كل ثيم بألوانه وخطه ومثال مصغّر لشريحة',
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.82,
          ),
          itemCount: presentationThemes.length,
          itemBuilder: (context, i) {
            final theme = presentationThemes[i];
            return ThemeCard(
              theme: theme,
              selected: _theme.id == theme.id,
              onTap: () => setState(() => _theme = theme),
            );
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _step = 0),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: RihabColors.pink),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'رجوع',
                  style: TextStyle(color: RihabColors.pink),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: GradientButton(
                label: _generating ? 'جارٍ التوليد... ✨' : 'ولّدي العرض كاملاً ✨',
                icon: Icons.auto_awesome,
                onPressed: _generating ? null : _generate,
              ),
            ),
          ],
        ),
        if (_generating) ...[
          const SizedBox(height: 20),
          const Center(child: CircularProgressIndicator(color: RihabColors.pink)),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              'الذكاء الاصطناعي يصنع عرضك شريحة بشريحة... 🎀',
              style: TextStyle(color: RihabColors.textMuted),
            ),
          ),
        ],
        if (_error != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _error!,
              style: TextStyle(color: Colors.red.shade700, height: 1.6),
            ),
          ),
        ],
      ],
    );
  }

  Widget _stepThree() {
    final slides = _slides ?? [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [_theme.primary, _theme.accent],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎉 عرضك جاهز يا جميلة!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_generatedTopic ?? ''} • ${slides.length} شرائح • ثيم ${_theme.name}',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Text('🌸', style: TextStyle(fontSize: 36)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _providerChip(),
            const SizedBox(width: 8),
            const Expanded(
              child: Text(
                'التبديل بين المزودات تلقائي عند بلوغ الحد اليومي 🌸',
                style: TextStyle(fontSize: 12, color: RihabColors.textMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _switchNoteBanner(),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: GradientButton(
                label: 'نسخ العرض كاملاً',
                icon: Icons.copy,
                small: true,
                onPressed: () => copyText(
                  context,
                  formatFullPresentation(
                    topic: _generatedTopic ?? _topicController.text.trim(),
                    themeName: _theme.name,
                    slides: slides,
                  ),
                  'تم نسخ العرض كاملاً 🌸',
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  SharePlus.instance.share(
                    ShareParams(
                      text: formatFullPresentation(
                        topic: _generatedTopic ?? _topicController.text.trim(),
                        themeName: _theme.name,
                        slides: slides,
                      ),
                      subject: 'عرض تقديمي: ${_generatedTopic ?? ''} 🌸',
                    ),
                  );
                },
                icon: const Icon(Icons.share, color: RihabColors.pink),
                label: const Text(
                  'مشاركة',
                  style: TextStyle(color: RihabColors.pink),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: RihabColors.pink),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...List.generate(
          slides.length,
          (i) => GeneratedSlideCard(
            slide: slides[i],
            number: i + 1,
            theme: _theme,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.refresh, color: RihabColors.pink),
            label: const Text(
              'إنشاء عرض جديد ✨',
              style: TextStyle(color: RihabColors.pink),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: const BorderSide(color: RihabColors.pink),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
