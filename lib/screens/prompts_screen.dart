// شاشة «النص القوي» — دليل كتابة المطالبات + صانع النص القوي التفاعلي
// + مكتبة نصوص جاهزة قابلة للنسخ.
import 'package:flutter/material.dart';
import '../prompts_data.dart';
import '../themes_data.dart';
import '../ui_kit.dart';
import 'ai_screen.dart';

class PromptsScreen extends StatefulWidget {
  const PromptsScreen({super.key});

  @override
  State<PromptsScreen> createState() => _PromptsScreenState();
}

class _PromptsScreenState extends State<PromptsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // حقول صانع النص القوي.
  final _topicController = TextEditingController();
  String _audience = 'جامعي';
  int _slideCount = 8;
  String _style = 'ملهم';
  final _goalController = TextEditingController();
  String _themeId = 'pink';
  String _composed = '';

  static const List<String> _audiences = [
    'جامعي',
    'عمل',
    'تعليمي',
    'شخصي',
    'أطفال',
    'عام',
  ];
  static const List<String> _styles = [
    'ملهم',
    'رسمي',
    'مرح',
    'بسيط',
    'فاخر',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _topicController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  String _composePrompt() {
    final topic = _topicController.text.trim();
    final goal = _goalController.text.trim();
    final theme = themeById(_themeId);
    final buffer = StringBuffer();
    buffer.write('أنت خبيرة عروض تقديمية محترفة. ');
    buffer.write('أنشئي عرضاً تقديمياً عن "$topic" ');
    buffer.write('في $_slideCount شرائح، ');
    buffer.write('للجمهور: $_audience، ');
    buffer.write('بأسلوب $_style وثيم ${theme.name}، ');
    if (goal.isNotEmpty) {
      buffer.write('والهدف: $goal. ');
    }
    buffer.write('اتبعي بنية القصة: افتتاحية جذابة ← مشكلة ← حل ← خاتمة قوية.');
    return buffer.toString();
  }

  void _openAiWithPrompt() {
    final prompt = _composed.isEmpty ? _composePrompt() : _composed;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AiScreen(
          initialTopic: _topicController.text.trim(),
          initialAudience: _audience,
          initialSlideCount: _slideCount,
          initialThemeId: _themeId,
          initialCustomPrompt: prompt,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('✍️ النص القوي الاحترافي'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
        bottom: TabBar(
          controller: _tabController,
          labelColor: RihabColors.pink,
          unselectedLabelColor: RihabColors.textMuted,
          indicatorColor: RihabColors.pink,
          tabs: const [
            Tab(text: '📖 الدليل'),
            Tab(text: '🪄 صانع النص'),
            Tab(text: '📚 مكتبة جاهزة'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _guideTab(),
          _builderTab(),
          _libraryTab(),
        ],
      ),
    );
  }

  Widget _guideTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: RihabColors.pinkGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'الصيغة الذهبية للنص القوي:\nالدور + الموضوع + الجمهور + عدد الشرائح + الأسلوب + الهدف',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 1.7,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...goldenFormula.map(
          (step) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFF0D6DE)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(step.emoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: RihabColors.textDark,
                        ),
                      ),
                      Text(
                        step.description,
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.6,
                          color: RihabColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.example,
                        style: const TextStyle(
                          fontSize: 13,
                          color: RihabColors.pink,
                          fontWeight: FontWeight.bold,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        const SectionTitle(title: '✅ صحيح مقابل ❌ خاطئ'),
        const SizedBox(height: 10),
        ...promptExamples.map(
          (ex) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFF0D6DE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '❌ ${ex.bad}',
                  style: TextStyle(
                    color: Colors.red.shade700,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '✅ ${ex.good}',
                  style: TextStyle(
                    color: Colors.green.shade800,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'لماذا؟ ${ex.why}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: RihabColors.textMuted,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        const SectionTitle(title: '⚠️ أخطاء شائعة'),
        const SizedBox(height: 10),
        ...commonPromptMistakes.map(
          (m) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  m['text']!,
                  style: const TextStyle(fontSize: 13, height: 1.6),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _builderTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      children: [
        const SectionTitle(
          title: '🪄 صانع النص القوي',
          subtitle: 'املئي الحقول وسيركّب التطبيق نصاً احترافياً جاهزاً',
        ),
        const SizedBox(height: 14),
        _fieldLabel('📌 الموضوع'),
        TextField(
          controller: _topicController,
          onChanged: (_) => setState(() => _composed = ''),
          decoration: _inputDecoration('مثال: فوائد القراءة للأطفال'),
        ),
        const SizedBox(height: 14),
        _fieldLabel('👥 الجمهور'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _audiences.map((a) {
            final selected = _audience == a;
            return ChoiceChip(
              label: Text(a),
              selected: selected,
              onSelected: (_) => setState(() {
                _audience = a;
                _composed = '';
              }),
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
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _fieldLabel('🔢 عدد الشرائح'),
            Text(
              '$_slideCount شرائح',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: RihabColors.pink,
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
          onChanged: (v) => setState(() {
            _slideCount = v.round();
            _composed = '';
          }),
        ),
        _fieldLabel('🎨 الأسلوب / النبرة'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _styles.map((s) {
            final selected = _style == s;
            return ChoiceChip(
              label: Text(s),
              selected: selected,
              onSelected: (_) => setState(() {
                _style = s;
                _composed = '';
              }),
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
        const SizedBox(height: 14),
        _fieldLabel('🎯 الهدف من العرض'),
        TextField(
          controller: _goalController,
          onChanged: (_) => setState(() => _composed = ''),
          decoration: _inputDecoration('مثال: إقناع الجمهور بتبني العادة'),
        ),
        const SizedBox(height: 14),
        _fieldLabel('🎨 الثيم'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: presentationThemes.take(6).map((t) {
            final selected = _themeId == t.id;
            return ChoiceChip(
              label: Text(t.name),
              selected: selected,
              onSelected: (_) => setState(() {
                _themeId = t.id;
                _composed = '';
              }),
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
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: GradientButton(
            label: 'ركّب لي النص القوي ✨',
            icon: Icons.auto_awesome,
            onPressed: () {
              if (_topicController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('اكتبي الموضوع أولاً 🌸'),
                    backgroundColor: RihabColors.pink,
                  ),
                );
                return;
              }
              setState(() => _composed = _composePrompt());
            },
          ),
        ),
        if (_composed.isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: RihabColors.pink.withValues(alpha: 0.4)),
            ),
            child: Text(
              _composed,
              style: const TextStyle(fontSize: 15, height: 1.8),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: 'نسخ النص',
                  icon: Icons.copy,
                  small: true,
                  onPressed: () => copyText(
                    context,
                    _composed,
                    'تم نسخ النص القوي 🌸',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openAiWithPrompt,
                  icon: const Icon(Icons.send, color: RihabColors.pink),
                  label: const Text(
                    'أرسله للذكاء ✨',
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
        ],
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: RihabColors.textDark,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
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
    );
  }

  Widget _libraryTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      itemCount: readyPrompts.length,
      itemBuilder: (context, i) {
        final rp = readyPrompts[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFF0D6DE)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(rp.emoji, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rp.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: RihabColors.textDark,
                          ),
                        ),
                        Text(
                          rp.category,
                          style: const TextStyle(
                            fontSize: 12,
                            color: RihabColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                rp.prompt,
                style: const TextStyle(fontSize: 14, height: 1.7),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: GradientButton(
                      label: 'نسخ النص',
                      icon: Icons.copy,
                      small: true,
                      onPressed: () => copyText(
                        context,
                        rp.prompt,
                        'تم نسخ النص 🌸',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => AiScreen(
                              initialTopic: rp.title,
                              initialCustomPrompt: rp.prompt,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.send,
                        color: RihabColors.pink,
                        size: 18,
                      ),
                      label: const Text(
                        'استخدميه ✨',
                        style: TextStyle(color: RihabColors.pink),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        side: const BorderSide(color: RihabColors.pink),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
