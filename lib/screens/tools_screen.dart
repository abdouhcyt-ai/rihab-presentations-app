// قسم «أدوات مساعدة 🛠️» — 13 أداة عملية للعروض التقديمية:
// التخطيط (معالج خطة العمل، محلل المهمة، حاسبة الوقت)،
// الإنشاء (لوحات الألوان، عناوين جذابة، عبارات، نص إلى نقاط)،
// التدريب والمراجعة (مؤقت، قائمة تحقق، أسئلة متوقعة، مدقق، مراجعة جودة)،
// وموارد مجانية. كلها بنفس التصميم الأنثوي.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../ai_service.dart';
import '../tools_data.dart';
import '../ui_kit.dart';

/// شاشة قسم الأدوات المساعدة (بطاقات الأدوات الـ13).
class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(title: const Text('أدوات مساعدة 🛠️')),
      body: Container(
        decoration: const BoxDecoration(gradient: RihabColors.softGradient),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
            const SectionTitle(
              title: '🗺️ التخطيط',
              subtitle: 'خططي عرضك قبل أن تبدئي',
            ),
            const SizedBox(height: 12),
            _ToolCard(
              emoji: '🧭',
              title: 'معالج خطة العمل',
              subtitle: '5 خطوات تبني خطة عرض كاملة: بحث، شرائح، تصميم، تدريب',
              color: const Color(0xFF26A69A),
              onTap: () => _open(context, const WizardToolScreen()),
            ),
            _ToolCard(
              emoji: '🔍',
              title: 'محلل الموضوع / المهمة',
              subtitle: 'الصقي نص المهمة فيحلّله الذكاء: الجمهور، الهدف، الزوايا، البنية',
              color: const Color(0xFF5C6BC0),
              onTap: () => _open(context, const AnalyzerToolScreen()),
            ),
            _ToolCard(
              emoji: '🕐',
              title: 'حاسبة وقت العرض',
              subtitle: 'عدد الشرائح والدقائق لكل شريحة — يحسب الوقت الكلي وتقسيمه',
              color: const Color(0xFFFF7043),
              onTap: () => _open(context, const TimeCalcToolScreen()),
            ),
            const SizedBox(height: 20),
            const SectionTitle(
              title: '✨ الإنشاء',
              subtitle: 'اصنعي محتوى وتصميماً جميلاً',
            ),
            const SizedBox(height: 12),
            _ToolCard(
              emoji: '🎨',
              title: 'مولّد لوحات الألوان',
              subtitle: 'اختاري لوناً أساسياً واحصلي على 5 لوحات متناسقة مع رموز HEX',
              color: RihabColors.pink,
              onTap: () => _open(context, const PaletteToolScreen()),
            ),
            _ToolCard(
              emoji: '✨',
              title: 'مولّد عناوين جذابة',
              subtitle: 'اكتبي موضوعك فيقترح الذكاء 5 عناوين جذابة',
              color: const Color(0xFFAB47BC),
              onTap: () => _open(context, const TitlesToolScreen()),
            ),
            _ToolCard(
              emoji: '💬',
              title: 'عبارات افتتاحية وختامية',
              subtitle: '10 افتتاحيات قوية و10 خاتمات مؤثرة جاهزة للنسخ',
              color: const Color(0xFF7E57C2),
              onTap: () => _open(context, const PhrasesToolScreen()),
            ),
            _ToolCard(
              emoji: '✂️',
              title: 'محوّل نص إلى نقاط',
              subtitle: 'الصقي فقرة نصية فيحوّلها إلى نقاط مختصرة للشرائح',
              color: const Color(0xFF43A047),
              onTap: () => _open(context, const BulletsToolScreen()),
            ),
            const SizedBox(height: 20),
            const SectionTitle(
              title: '🎤 التدريب والمراجعة',
              subtitle: 'تدرّبي وراجعي قبل أن تقدمي',
            ),
            const SizedBox(height: 12),
            _ToolCard(
              emoji: '⏱️',
              title: 'مؤقت التدريب',
              subtitle: 'تدرّبي على الإلقاء بالوقت: وقت لكل شريحة وتنبيه عند الانتهاء',
              color: const Color(0xFF00897B),
              onTap: () => _open(context, const TimerToolScreen()),
            ),
            _ToolCard(
              emoji: '✅',
              title: 'قائمة تحقق قبل العرض',
              subtitle: 'مهام ما قبل العرض مع شريط تقدّم تُحفظ على هاتفك',
              color: const Color(0xFF66BB6A),
              onTap: () => _open(context, const ChecklistToolScreen()),
            ),
            _ToolCard(
              emoji: '❓',
              title: 'أسئلة متوقعة',
              subtitle: 'اكتبي موضوعك فيولّد الذكاء أسئلة الجمهور مع إجابات مقترحة',
              color: const Color(0xFFFF8F00),
              onTap: () => _open(context, const QuestionsToolScreen()),
            ),
            _ToolCard(
              emoji: '🔍',
              title: 'مدقّق العرض',
              subtitle: 'فحص ذاتي من 10 قواعد مع نتيجة من 10 ونصيحة لتحسين أضعف نقطة',
              color: const Color(0xFF5C6BC0),
              onTap: () => _open(
                context,
                const RulesCheckScreen(
                  title: 'مدقّق العرض 🔍',
                  subtitle: 'علّمي كل قاعدة تنطبق على عرضك',
                  rules: presentationCheckRules,
                  perfectMessage: 'عرضك ممتاز! 🎉 كل القواعد العشر مطبّقة.',
                ),
              ),
            ),
            _ToolCard(
              emoji: '🔬',
              title: 'تحليل العرض الكامل',
              subtitle: 'تحليل مفصّل: محتوى وشرائح وتصميم وإلقاء وجمهور مع درجات من 100 وإصلاحات محددة',
              color: const Color(0xFF00897B),
              onTap: () => _open(context, const FullAnalysisToolScreen()),
            ),
            _ToolCard(
              emoji: '✅',
              title: 'مراجعة الجودة قبل التسليم',
              subtitle: 'فحص نهائي من 8 نقاط: الرسالة، القصة، التصميم، الأرقام…',
              color: const Color(0xFFD81B60),
              onTap: () => _open(
                context,
                const RulesCheckScreen(
                  title: 'مراجعة الجودة ✅',
                  subtitle: 'راجعي عرضك نقطة نقطة قبل التسليم',
                  rules: qualityReviewRules,
                  perfectMessage: 'عرضك جاهز للتسليم! 🎉 كل نقاط الجودة مكتملة.',
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SectionTitle(
              title: '🌐 موارد مجانية',
              subtitle: 'مواقع تفيد عروضك',
            ),
            const SizedBox(height: 12),
            _ToolCard(
              emoji: '🖼️',
              title: 'دليل الموارد المجانية',
              subtitle: 'صور وأيقونات وخطوط مجانية: Unsplash وPexels وFlaticon وغيرها',
              color: const Color(0xFF42A5F5),
              onTap: () => _open(context, const ResourcesToolScreen()),
            ),
          ],
        ),
      ),
    );
  }

  static void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }
}

/// بطاقة أداة في القسم.
class _ToolCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ToolCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0D6DE)),
        boxShadow: [
          BoxShadow(
            color: RihabColors.pink.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 26)),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: RihabColors.textDark,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: RihabColors.textMuted,
            height: 1.5,
          ),
        ),
        trailing: const Icon(Icons.chevron_left, color: RihabColors.textMuted),
        onTap: onTap,
      ),
    );
  }
}

/// هيكل شاشة أداة: AppBar + خلفية متدرجة + قائمة تمرير.
class _ToolScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _ToolScaffold({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(title: Text(title)),
      body: Container(
        decoration: const BoxDecoration(gradient: RihabColors.softGradient),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: children,
        ),
      ),
    );
  }
}

/// بطاقة بيضاء عامة داخل شاشات الأدوات.
class _WhiteCard extends StatelessWidget {
  final Widget child;

  const _WhiteCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0D6DE)),
        boxShadow: [
          BoxShadow(
            color: RihabColors.pink.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// تنسيق دقائق:ثوانٍ (مثل 04:30).
String _formatClock(int totalSeconds) {
  final m = totalSeconds ~/ 60;
  final s = totalSeconds % 60;
  return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
}

// ——— 1) مؤقت التدريب ⏱️ ———

class TimerToolScreen extends StatefulWidget {
  const TimerToolScreen({super.key});

  @override
  State<TimerToolScreen> createState() => _TimerToolScreenState();
}

class _TimerToolScreenState extends State<TimerToolScreen> {
  int _slides = 8;
  int _totalMinutes = 15;
  int _remainingSeconds = 15 * 60;
  int _elapsedSeconds = 0;
  bool _running = false;
  bool _finished = false;
  Timer? _timer;

  int get _totalSeconds => _totalMinutes * 60;

  int get _perSlideSeconds =>
      _slides == 0 ? 0 : (_totalSeconds / _slides).round();

  int get _currentSlide {
    if (_perSlideSeconds == 0) return 1;
    final slide = (_elapsedSeconds / _perSlideSeconds).floor() + 1;
    return slide.clamp(1, _slides);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = _totalSeconds;
      _elapsedSeconds = 0;
      _running = false;
      _finished = false;
    });
  }

  void _start() {
    if (_remainingSeconds <= 0) _reset();
    setState(() {
      _running = true;
      _finished = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        _remainingSeconds--;
        _elapsedSeconds++;
        if (_remainingSeconds <= 0) {
          _remainingSeconds = 0;
          _running = false;
          _finished = true;
          _timer?.cancel();
        }
      });
      if (_finished && mounted) {
        showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('انتهى الوقت! ⏰'),
            content: const Text(
              'أحسنتِ! أكملتِ التدريب على العرض كاملاً. راجعي الشرائح التي تأخرتِ فيها. 🌸',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('حسناً 💗'),
              ),
            ],
          ),
        );
      }
    });
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  @override
  Widget build(BuildContext context) {
    final progress = _totalSeconds == 0
        ? 0.0
        : 1.0 - (_remainingSeconds / _totalSeconds);
    return _ToolScaffold(
      title: 'مؤقت التدريب ⏱️',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'عدد الشرائح',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _slides.toDouble(),
                      min: 3,
                      max: 30,
                      divisions: 27,
                      label: '$_slides',
                      activeColor: RihabColors.pink,
                      onChanged: _running
                          ? null
                          : (v) => setState(() {
                                _slides = v.round();
                                _reset();
                              }),
                    ),
                  ),
                  Text('$_slides',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const Text(
                'الوقت الكلي (بالدقائق)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _totalMinutes.toDouble(),
                      min: 5,
                      max: 60,
                      divisions: 55,
                      label: '$_totalMinutes',
                      activeColor: RihabColors.pink,
                      onChanged: _running
                          ? null
                          : (v) => setState(() {
                                _totalMinutes = v.round();
                                _reset();
                              }),
                    ),
                  ),
                  Text('$_totalMinutes د',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '⏱️ الوقت لكل شريحة: ${_formatClock(_perSlideSeconds)} تقريباً',
                style: const TextStyle(color: RihabColors.textMuted),
              ),
            ],
          ),
        ),
        _WhiteCard(
          child: Column(
            children: [
              Text(
                _formatClock(_remainingSeconds),
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: _finished ? RihabColors.pink : RihabColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: RihabColors.pinkBg,
                color: RihabColors.pink,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 12),
              Text(
                _finished
                    ? 'انتهى الوقت! ⏰'
                    : 'الشريحة الحالية: $_currentSlide من $_slides',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: RihabColors.textDark,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GradientButton(
                    label: _running ? 'إيقاف مؤقت' : 'بدء ▶️',
                    icon: _running ? Icons.pause : Icons.play_arrow,
                    onPressed: _running ? _pause : _start,
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: RihabColors.pink,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const _WhiteCard(
          child: Text(
            '💡 نصيحة: تدرّبي بصوت عالٍ وكأن الجمهور أمامك، وانتقلي للشريحة التالية عندما ينتهي وقتها — هكذا تتعودين على إيقاع العرض الحقيقي. 🌸',
            style: TextStyle(height: 1.7, color: RihabColors.textMuted),
          ),
        ),
      ],
    );
  }
}

// ——— 2) قائمة تحقق قبل العرض ✅ ———

class ChecklistToolScreen extends StatefulWidget {
  const ChecklistToolScreen({super.key});

  @override
  State<ChecklistToolScreen> createState() => _ChecklistToolScreenState();
}

class _ChecklistToolScreenState extends State<ChecklistToolScreen> {
  static const _prefsKey = 'tools_checklist_v1';
  List<bool> _checked = List.filled(preShowChecklist.length, false);
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey);
    if (mounted) {
      setState(() {
        if (saved != null && saved.length == preShowChecklist.length) {
          _checked = saved.map((s) => s == '1').toList();
        }
        _loaded = true;
      });
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _prefsKey,
      _checked.map((b) => b ? '1' : '0').toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = _checked.where((b) => b).length;
    final total = preShowChecklist.length;
    return _ToolScaffold(
      title: 'قائمة تحقق قبل العرض ✅',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'أنجزتِ $done من $total',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(
                          () => _checked = List.filled(total, false));
                      _save();
                    },
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('إعادة تعيين'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: total == 0 ? 0 : done / total,
                backgroundColor: RihabColors.pinkBg,
                color: RihabColors.pink,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
              if (done == total && _loaded) ...[
                const SizedBox(height: 12),
                const Text(
                  '🎉 ممتاز! كل شيء جاهز — أنتِ مستعدة للعرض!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: RihabColors.pink,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!_loaded)
          const Center(child: CircularProgressIndicator())
        else
          ...List.generate(total, (i) {
            final item = preShowChecklist[i];
            return _WhiteCard(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: RihabColors.pink,
                title: Text(
                  '${item.emoji}  ${item.text}',
                  style: TextStyle(
                    decoration:
                        _checked[i] ? TextDecoration.lineThrough : null,
                    color: _checked[i]
                        ? RihabColors.textMuted
                        : RihabColors.textDark,
                  ),
                ),
                value: _checked[i],
                onChanged: (v) {
                  setState(() => _checked[i] = v ?? false);
                  _save();
                },
              ),
            );
          }),
      ],
    );
  }
}

// ——— 3) مولّد لوحات الألوان 🎨 ———

class PaletteToolScreen extends StatefulWidget {
  const PaletteToolScreen({super.key});

  @override
  State<PaletteToolScreen> createState() => _PaletteToolScreenState();
}

class _PaletteToolScreenState extends State<PaletteToolScreen> {
  Color _base = const Color(0xFFEC407A);

  void _setBase(Color color) {
    setState(() => _base = color);
  }

  @override
  Widget build(BuildContext context) {
    final palettes = generateColorPalettes(_base);
    final r = _base.red;
    final g = _base.green;
    final b = _base.blue;
    return _ToolScaffold(
      title: 'مولّد لوحات الألوان 🎨',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'اختاري لوناً أساسياً جاهزاً:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: presetBaseColors.map((color) {
                  final selected = color.value == _base.value;
                  return InkWell(
                    onTap: () => _setBase(color),
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected
                              ? RihabColors.textDark
                              : Colors.transparent,
                          width: 3,
                        ),
                      ),
                      child: selected
                          ? const Icon(Icons.check,
                              color: Colors.white, size: 20)
                          : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              const Text(
                'أو عدّلي اللون بنفسك (أحمر / أخضر / أزرق):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              _rgbSlider('أحمر', r, Colors.red, (v) {
                _setBase(Color.fromARGB(255, v, g, b));
              }),
              _rgbSlider('أخضر', g, Colors.green, (v) {
                _setBase(Color.fromARGB(255, r, v, b));
              }),
              _rgbSlider('أزرق', b, Colors.blue, (v) {
                _setBase(Color.fromARGB(255, r, g, v));
              }),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _base,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'لونك الأساسي: ${colorToHex(_base)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () =>
                        copyText(context, colorToHex(_base), 'تم نسخ اللون 🌸'),
                    icon: const Icon(Icons.copy, color: RihabColors.pink),
                    tooltip: 'نسخ اللون',
                  ),
                ],
              ),
            ],
          ),
        ),
        ...palettes.map(
          (palette) => _WhiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  palette.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  palette.description,
                  style: const TextStyle(color: RihabColors.textMuted),
                ),
                const SizedBox(height: 12),
                Row(
                  children: palette.colors.map((color) {
                    final hex = colorToHex(color);
                    return Expanded(
                      child: InkWell(
                        onTap: () => copyText(context, hex, 'تم نسخ $hex 🌸'),
                        child: Column(
                          children: [
                            Container(
                              height: 56,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.black12),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              hex,
                              style: const TextStyle(
                                fontSize: 10,
                                color: RihabColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const _WhiteCard(
          child: Text(
            '💡 اضغطي على أي لون لنسخ رمزه، ثم الصقيه في PowerPoint (تنسيق ← لون مخصص) لتطبيق نفس اللوحة على عرضك. 🌸',
            style: TextStyle(height: 1.7, color: RihabColors.textMuted),
          ),
        ),
      ],
    );
  }

  Widget _rgbSlider(
      String label, int value, Color color, ValueChanged<int> onChanged) {
    return Row(
      children: [
        SizedBox(
          width: 44,
          child: Text(label, style: const TextStyle(fontSize: 13)),
        ),
        Expanded(
          child: Slider(
            value: value.toDouble(),
            min: 0,
            max: 255,
            divisions: 255,
            activeColor: color,
            onChanged: (v) => onChanged(v.round()),
          ),
        ),
        SizedBox(
          width: 34,
          child: Text('$value',
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

// ——— 4) دليل الموارد المجانية 🖼️ ———

class ResourcesToolScreen extends StatelessWidget {
  const ResourcesToolScreen({super.key});

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذّر فتح الرابط — تحققي من الإنترنت 🌸')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'دليل الموارد المجانية 🖼️',
      children: [
        const _WhiteCard(
          child: Text(
            'مواقع مجانية تفيد عروضك: صور وأيقونات وخطوط. اضغطي على أي بطاقة لفتح الموقع في المتصفح 🌸',
            style: TextStyle(height: 1.7, color: RihabColors.textMuted),
          ),
        ),
        ...freeResources.map(
          (r) => _WhiteCard(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: RihabColors.pink.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(r.emoji, style: const TextStyle(fontSize: 26)),
                ),
              ),
              title: Text(
                r.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                r.description,
                style: const TextStyle(
                  fontSize: 12,
                  color: RihabColors.textMuted,
                  height: 1.5,
                ),
              ),
              trailing: const Icon(Icons.open_in_new, color: RihabColors.pink),
              onTap: () => _openLink(context, r.url),
            ),
          ),
        ),
      ],
    );
  }
}

// ——— 5) حاسبة وقت العرض 🕐 ———

class TimeCalcToolScreen extends StatefulWidget {
  const TimeCalcToolScreen({super.key});

  @override
  State<TimeCalcToolScreen> createState() => _TimeCalcToolScreenState();
}

class _TimeCalcToolScreenState extends State<TimeCalcToolScreen> {
  int _slides = 10;
  double _minutesPerSlide = 2.0;

  @override
  Widget build(BuildContext context) {
    final plan = calculatePresentationTime(
      slideCount: _slides,
      minutesPerSlide: _minutesPerSlide,
    );
    return _ToolScaffold(
      title: 'حاسبة وقت العرض 🕐',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('عدد الشرائح',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _slides.toDouble(),
                      min: 3,
                      max: 40,
                      divisions: 37,
                      label: '$_slides',
                      activeColor: RihabColors.pink,
                      onChanged: (v) => setState(() => _slides = v.round()),
                    ),
                  ),
                  Text('$_slides',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const Text('الدقائق لكل شريحة',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _minutesPerSlide,
                      min: 0.5,
                      max: 5.0,
                      divisions: 9,
                      label: '$_minutesPerSlide',
                      activeColor: RihabColors.pink,
                      onChanged: (v) =>
                          setState(() => _minutesPerSlide = v),
                    ),
                  ),
                  Text('${_minutesPerSlide.toStringAsFixed(1)} د',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ),
        _WhiteCard(
          child: Column(
            children: [
              const Text('⏱️ الوقت الكلي للعرض',
                  style: TextStyle(color: RihabColors.textMuted)),
              Text(
                '${plan.totalMinutes} دقيقة',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: RihabColors.pink,
                ),
              ),
              const SizedBox(height: 12),
              _timeRow('👋', 'المقدمة', plan.introMinutes),
              _timeRow('📊', 'العرض', plan.bodyMinutes),
              _timeRow('🎯', 'الخاتمة', plan.conclusionMinutes),
              _timeRow('❓', 'الأسئلة', plan.qaMinutes),
            ],
          ),
        ),
        _WhiteCard(
          child: Text(
            '💡 ${plan.advice}',
            style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
          ),
        ),
      ],
    );
  }

  Widget _timeRow(String emoji, String label, int minutes) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 15)),
          ),
          Text(
            '$minutes د',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: RihabColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ——— 6) أسئلة متوقعة ❓ ———

class QuestionsToolScreen extends StatefulWidget {
  const QuestionsToolScreen({super.key});

  @override
  State<QuestionsToolScreen> createState() => _QuestionsToolScreenState();
}

class _QuestionsToolScreenState extends State<QuestionsToolScreen> {
  final _topicController = TextEditingController();
  bool _loading = false;
  QaGenerationResult? _result;

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  Future<void> _generate() async {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتبي موضوع العرض أولاً 🌸')),
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    setState(() {
      _loading = true;
      _result = null;
    });
    final result = await generateExpectedQuestions(
      settings: settings,
      topic: topic,
    );
    if (!mounted) return;
    setState(() {
      _result = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'أسئلة متوقعة ❓',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'موضوع عرضك:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  hintText: 'مثال: الطاقة الشمسية',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: _loading ? 'جارٍ التوليد…' : 'ولّدي الأسئلة ✨',
                icon: Icons.auto_awesome,
                onPressed: _loading ? null : _generate,
              ),
            ],
          ),
        ),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          ),
        if (_result != null) ...[
          if (_result!.note != null)
            _WhiteCard(
              child: Text(
                '💡 ${_result!.note!}',
                style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
              ),
            ),
          _WhiteCard(
            child: Text(
              '🤖 بواسطة: ${_result!.providerLabel}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ..._result!.items.map(
            (qa) => _WhiteCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '❓ ${qa.question}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '💬 ${qa.answer}',
                    style: const TextStyle(
                      color: RihabColors.textMuted,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => copyText(
                        context,
                        'س: ${qa.question}\nج: ${qa.answer}',
                        'تم نسخ السؤال والإجابة 🌸',
                      ),
                      icon: const Icon(Icons.copy, size: 16),
                      label: const Text('نسخ'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ——— 7) عبارات افتتاحية وختامية 💬 ———

class PhrasesToolScreen extends StatelessWidget {
  const PhrasesToolScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'عبارات افتتاحية وختامية 💬',
      children: [
        const _WhiteCard(
          child: Text(
            'عبارات جاهزة تفتتحين وتختمين بها عرضك بقوة. اضغطي «نسخ» على أي عبارة، وبدّلي ما بين القوسين بما يناسب موضوعك 🌸',
            style: TextStyle(height: 1.7, color: RihabColors.textMuted),
          ),
        ),
        const SectionTitle(title: '🚀 افتتاحيات قوية'),
        const SizedBox(height: 12),
        ...openingPhrases.map(
          (p) => _PhraseCard(text: p, icon: '🚀'),
        ),
        const SizedBox(height: 20),
        const SectionTitle(title: '🎯 خاتمات مؤثرة'),
        const SizedBox(height: 12),
        ...closingPhrases.map(
          (p) => _PhraseCard(text: p, icon: '🎯'),
        ),
      ],
    );
  }
}

class _PhraseCard extends StatelessWidget {
  final String text;
  final String icon;

  const _PhraseCard({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, height: 1.7),
            ),
          ),
          IconButton(
            onPressed: () => copyText(context, text, 'تم نسخ العبارة 🌸'),
            icon: const Icon(Icons.copy, color: RihabColors.pink, size: 20),
            tooltip: 'نسخ',
          ),
        ],
      ),
    );
  }
}

// ——— 8) مولّد عناوين جذابة ✨ ———

class TitlesToolScreen extends StatefulWidget {
  const TitlesToolScreen({super.key});

  @override
  State<TitlesToolScreen> createState() => _TitlesToolScreenState();
}

class _TitlesToolScreenState extends State<TitlesToolScreen> {
  final _topicController = TextEditingController();
  bool _loading = false;
  TitlesGenerationResult? _result;

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  Future<void> _generate() async {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتبي موضوع العرض أولاً 🌸')),
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    setState(() {
      _loading = true;
      _result = null;
    });
    final result = await generateCatchyTitles(
      settings: settings,
      topic: topic,
    );
    if (!mounted) return;
    setState(() {
      _result = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'مولّد عناوين جذابة ✨',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'موضوع عرضك:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  hintText: 'مثال: الذكاء الاصطناعي في التعليم',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: _loading ? 'جارٍ التوليد…' : 'اقترحي عناوين ✨',
                icon: Icons.auto_awesome,
                onPressed: _loading ? null : _generate,
              ),
            ],
          ),
        ),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          ),
        if (_result != null) ...[
          if (_result!.note != null)
            _WhiteCard(
              child: Text(
                '💡 ${_result!.note!}',
                style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
              ),
            ),
          _WhiteCard(
            child: Text(
              '🤖 بواسطة: ${_result!.providerLabel}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ..._result!.titles.map(
            (title) => _WhiteCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('✨', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        height: 1.6,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () =>
                        copyText(context, title, 'تم نسخ العنوان 🌸'),
                    icon: const Icon(Icons.copy, color: RihabColors.pink, size: 20),
                    tooltip: 'نسخ',
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ——— 9) مدقّق العرض + مراجعة الجودة (قائمة قواعد مع نتيجة) ———

class RulesCheckScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<CheckRule> rules;
  final String perfectMessage;

  const RulesCheckScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rules,
    required this.perfectMessage,
  });

  @override
  State<RulesCheckScreen> createState() => _RulesCheckScreenState();
}

class _RulesCheckScreenState extends State<RulesCheckScreen> {
  late List<bool> _checked;

  @override
  void initState() {
    super.initState();
    _checked = List.filled(widget.rules.length, false);
  }

  @override
  Widget build(BuildContext context) {
    final done = _checked.where((b) => b).length;
    final total = widget.rules.length;
    final weakestIndex = _checked.indexWhere((b) => !b);
    return _ToolScaffold(
      title: widget.title,
      children: [
        _WhiteCard(
          child: Column(
            children: [
              Text(
                '$done / $total',
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: RihabColors.pink,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: total == 0 ? 0 : done / total,
                backgroundColor: RihabColors.pinkBg,
                color: RihabColors.pink,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 12),
              Text(
                done == total
                    ? widget.perfectMessage
                    : weakestIndex >= 0
                        ? '🎯 أضعف نقطة: ${widget.rules[weakestIndex].title} — ${widget.rules[weakestIndex].tip}'
                        : widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () => setState(
                    () => _checked = List.filled(total, false)),
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('إعادة الفحص'),
              ),
            ],
          ),
        ),
        ...List.generate(total, (i) {
          final rule = widget.rules[i];
          return _WhiteCard(
            child: CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: RihabColors.pink,
              title: Text(
                rule.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  decoration: _checked[i] ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                '${rule.description}\n💡 ${rule.tip}',
                style: const TextStyle(height: 1.6),
              ),
              isThreeLine: true,
              value: _checked[i],
              onChanged: (v) => setState(() => _checked[i] = v ?? false),
            ),
          );
        }),
      ],
    );
  }
}

// ——— 10) محوّل نص إلى نقاط ✂️ ———

class BulletsToolScreen extends StatefulWidget {
  const BulletsToolScreen({super.key});

  @override
  State<BulletsToolScreen> createState() => _BulletsToolScreenState();
}

class _BulletsToolScreenState extends State<BulletsToolScreen> {
  final _textController = TextEditingController();
  List<String> _bullets = [];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _convert() {
    final text = _textController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الصقي فقرة نصية أولاً 🌸')),
      );
      return;
    }
    setState(() => _bullets = textToBullets(text));
  }

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'محوّل نص إلى نقاط ✂️',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'الصقي الفقرة النصية هنا:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _textController,
                maxLines: 8,
                decoration: const InputDecoration(
                  hintText:
                      'مثال: الطاقة الشمسية مصدر نظيف ومتجدد للطاقة. تقلل الاعتماد على الوقود الأحفوري وتحافظ على البيئة...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: 'حوّلي إلى نقاط ✂️',
                icon: Icons.cut,
                onPressed: _convert,
              ),
            ],
          ),
        ),
        if (_bullets.isNotEmpty) ...[
          _WhiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'النقاط (${_bullets.length}):',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => copyText(
                        context,
                        _bullets.map((b) => '• $b').join('\n'),
                        'تم نسخ كل النقاط 🌸',
                      ),
                      icon: const Icon(Icons.copy_all, size: 18),
                      label: const Text('نسخ الكل'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ..._bullets.map(
                  (b) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('🌸 ',
                            style: TextStyle(fontSize: 14)),
                        Expanded(
                          child: Text(
                            b,
                            style: const TextStyle(fontSize: 15, height: 1.6),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              copyText(context, b, 'تم نسخ النقطة 🌸'),
                          icon: const Icon(Icons.copy,
                              color: RihabColors.pink, size: 18),
                          tooltip: 'نسخ',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const _WhiteCard(
            child: Text(
              '💡 كل نقطة هنا جاهزة لشريحة مستقلة — إذا كانت النقطة طويلة، قسّميها إلى نقطتين. 🌸',
              style: TextStyle(height: 1.7, color: RihabColors.textMuted),
            ),
          ),
        ],
      ],
    );
  }
}

// ——— 11) معالج «خطة العمل» التفاعلي 🧭 ———

const List<String> _wizardAudiences = [
  'جامعي',
  'عمل',
  'تعليمي',
  'شخصي',
  'أطفال',
  'عام',
];

class WizardToolScreen extends StatefulWidget {
  const WizardToolScreen({super.key});

  @override
  State<WizardToolScreen> createState() => _WizardToolScreenState();
}

class _WizardToolScreenState extends State<WizardToolScreen> {
  int _step = 0;
  final _topicController = TextEditingController();
  final _messageController = TextEditingController();
  String _audience = 'جامعي';
  String _structureId = 'story';
  WorkPlan? _plan;

  @override
  void dispose() {
    _topicController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  bool get _canNext {
    if (_step == 0) return _topicController.text.trim().isNotEmpty;
    if (_step == 2) return _messageController.text.trim().isNotEmpty;
    return true;
  }

  void _next() {
    if (!_canNext) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _step == 0 ? 'اكتبي موضوع العرض أولاً 🌸' : 'اكتبي الرسالة الواحدة أولاً 🌸',
          ),
        ),
      );
      return;
    }
    if (_step < 4) {
      setState(() => _step++);
    } else {
      setState(() {
        _plan = buildWorkPlan(
          topic: _topicController.text.trim(),
          audience: _audience,
          message: _messageController.text.trim(),
          structureId: _structureId,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _ToolScaffold(
      title: 'معالج خطة العمل 🧭',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الخطوة ${_step + 1} من 5',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: RihabColors.pink,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_step + 1) / 5,
                backgroundColor: RihabColors.pinkBg,
                color: RihabColors.pink,
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
              ),
            ],
          ),
        ),
        _WhiteCard(child: _stepContent()),
        Row(
          children: [
            if (_step > 0)
              OutlinedButton.icon(
                onPressed: () => setState(() {
                  _step--;
                  _plan = null;
                }),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('السابق'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: RihabColors.pink,
                ),
              ),
            const Spacer(),
            GradientButton(
              label: _step == 4 ? 'ولّدي الخطة 🧭' : 'التالي',
              icon: _step == 4 ? Icons.auto_awesome : Icons.arrow_back,
              onPressed: _next,
            ),
          ],
        ),
        if (_plan != null) ...[
          const SizedBox(height: 6),
          _WhiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🧭 خطتك الكاملة:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 8),
                Text('الموضوع: ${_plan!.topic}',
                    style: const TextStyle(height: 1.7)),
                Text('الجمهور: ${_plan!.audience}',
                    style: const TextStyle(height: 1.7)),
                Text('البنية: ${_plan!.structureLabel}',
                    style: const TextStyle(height: 1.7)),
                Text('الرسالة الواحدة: ${_plan!.message}',
                    style: const TextStyle(height: 1.7)),
              ],
            ),
          ),
          _planSection('🔍 نقاط البحث', _plan!.researchPoints),
          _planSection(
            '📊 مخطط الشرائح',
            _plan!.slideOutline
                .map((s) => '${s.title} — ${s.note}')
                .toList(),
          ),
          _planSection('🎨 اختيارات التصميم', _plan!.designChoices),
          _planSection('🎤 خطة التدريب', _plan!.trainingPlan),
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: 'نسخ الخطة كاملة',
                  icon: Icons.copy,
                  onPressed: () => copyText(
                    context,
                    _plan!.toFormattedText(),
                    'تم نسخ الخطة كاملة 🌸',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () =>
                    Share.share(_plan!.toFormattedText(), subject: 'خطة عرض: ${_plan!.topic}'),
                icon: const Icon(Icons.share),
                label: const Text('مشاركة'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: RihabColors.pink,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _planSection(String title, List<String> items) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🌸 ', style: TextStyle(fontSize: 14)),
                  Expanded(
                    child: Text(item, style: const TextStyle(height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepContent() {
    switch (_step) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1️⃣ ما الموضوع؟',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            const Text(
              'اكتبي موضوع عرضك في جملة واحدة واضحة.',
              style: TextStyle(color: RihabColors.textMuted),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _topicController,
              decoration: const InputDecoration(
                hintText: 'مثال: الطاقة الشمسية',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '2️⃣ من الجمهور؟',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            const Text(
              'اختاري من سيستمع إلى عرضك — فالجمهور يحدد اللغة والأمثلة.',
              style: TextStyle(color: RihabColors.textMuted),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _wizardAudiences.map((a) {
                final selected = _audience == a;
                return ChoiceChip(
                  label: Text(a),
                  selected: selected,
                  selectedColor: RihabColors.pink.withValues(alpha: 0.2),
                  onSelected: (_) => setState(() => _audience = a),
                );
              }).toList(),
            ),
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '3️⃣ ما الرسالة الواحدة؟',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            const Text(
              'إذا نسي الجمهور كل شيء، ما الجملة الواحدة التي يجب أن يتذكرها؟',
              style: TextStyle(color: RihabColors.textMuted),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _messageController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'مثال: الطاقة الشمسية أرخص وأنظف مما تظن.',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ],
        );
      case 3:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '4️⃣ ما بنية القصة؟',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            const Text(
              'اختاري البنية التي تناسب موضوعك — ستُبنى عليها شرائحك.',
              style: TextStyle(color: RihabColors.textMuted),
            ),
            const SizedBox(height: 12),
            ...storyStructures.map(
              (s) => RadioListTile<String>(
                title: Text(s.label,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(s.description),
                value: s.id,
                groupValue: _structureId,
                activeColor: RihabColors.pink,
                onChanged: (v) =>
                    setState(() => _structureId = v ?? 'story'),
              ),
            ),
          ],
        );
      default:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '5️⃣ خطة التنفيذ',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            const SizedBox(height: 8),
            Text(
              'راجعي إجاباتك: الموضوع «${_topicController.text.trim()}»، الجمهور «$_audience»، والرسالة «${_messageController.text.trim()}». اضغطي «ولّدي الخطة» للحصول على خطة عمل كاملة: نقاط بحث، مخطط شرائح، اختيارات تصميم، وخطة تدريب. 🌸',
              style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
            ),
          ],
        );
    }
  }
}

// ——— 12) محلل الموضوع / المهمة 🔍 ———

class AnalyzerToolScreen extends StatefulWidget {
  const AnalyzerToolScreen({super.key});

  @override
  State<AnalyzerToolScreen> createState() => _AnalyzerToolScreenState();
}

class _AnalyzerToolScreenState extends State<AnalyzerToolScreen> {
  final _taskController = TextEditingController();
  bool _loading = false;
  TaskAnalysisResult? _result;

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final text = _taskController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الصقي نص المهمة أو الموضوع أولاً 🌸')),
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    setState(() {
      _loading = true;
      _result = null;
    });
    final result = await analyzeTask(settings: settings, taskText: text);
    if (!mounted) return;
    setState(() {
      _result = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = _result?.analysis;
    return _ToolScaffold(
      title: 'محلل الموضوع / المهمة 🔍',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'الصقي نص المهمة أو اكتبي الموضوع:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _taskController,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'مثال: قدّم عرضاً عن الطاقة الشمسية لطلاب الجامعة خلال 15 دقيقة...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: _loading ? 'جارٍ التحليل…' : 'حلّلي المهمة 🔍',
                icon: Icons.search,
                onPressed: _loading ? null : _analyze,
              ),
            ],
          ),
        ),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          ),
        if (_result != null && a != null) ...[
          if (_result!.note != null)
            _WhiteCard(
              child: Text(
                '💡 ${_result!.note!}',
                style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
              ),
            ),
          _WhiteCard(
            child: Text(
              '🤖 بواسطة: ${_result!.providerLabel}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          _analysisCard('👥 الجمهور المستهدف', a.audience),
          _analysisCard('🎯 الهدف', a.goal),
          _analysisCard('📊 مستوى الصعوبة', a.difficulty),
          _analysisListCard('💡 الزوايا المهمة', a.angles),
          _analysisListCard('🗺️ البنية المقترحة', a.structure),
          _analysisListCard('❓ أسئلة توجّهك لنفسك', a.guidingQuestions),
        ],
      ],
    );
  }

  Widget _analysisCard(String title, String text) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text(text, style: const TextStyle(height: 1.7)),
        ],
      ),
    );
  }

  Widget _analysisListCard(String title, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🌸 ', style: TextStyle(fontSize: 14)),
                  Expanded(
                    child: Text(item, style: const TextStyle(height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ——— 13) تحليل العرض الكامل 🔬 ———

const List<String> _analysisAudiences = [
  'جامعي',
  'عمل',
  'تعليمي',
  'شخصي',
  'أطفال',
  'عام',
];

class FullAnalysisToolScreen extends StatefulWidget {
  const FullAnalysisToolScreen({super.key});

  @override
  State<FullAnalysisToolScreen> createState() => _FullAnalysisToolScreenState();
}

class _FullAnalysisToolScreenState extends State<FullAnalysisToolScreen> {
  final _topicController = TextEditingController();
  final _slidesTextController = TextEditingController();
  String _audience = 'جامعي';
  int _slideCount = 10;
  int _availableMinutes = 15;
  bool _loading = false;
  FullAnalysisResult? _result;

  @override
  void dispose() {
    _topicController.dispose();
    _slidesTextController.dispose();
    super.dispose();
  }

  Future<void> _analyze() async {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتبي موضوع العرض أولاً 🌸')),
      );
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    setState(() {
      _loading = true;
      _result = null;
    });
    final result = await analyzePresentation(
      settings: settings,
      topic: topic,
      audience: _audience,
      slideCount: _slideCount,
      availableMinutes: _availableMinutes,
      slidesText: _slidesTextController.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _result = result;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final analysis = _result?.analysis;
    return _ToolScaffold(
      title: 'تحليل العرض الكامل 🔬',
      children: [
        _WhiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('موضوع العرض:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: _topicController,
                decoration: const InputDecoration(
                  hintText: 'مثال: الطاقة الشمسية',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              const Text('الجمهور:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _analysisAudiences.map((a) {
                  final selected = _audience == a;
                  return ChoiceChip(
                    label: Text(a),
                    selected: selected,
                    selectedColor: RihabColors.pink.withValues(alpha: 0.2),
                    onSelected: (_) => setState(() => _audience = a),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              Text('عدد الشرائح: $_slideCount',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Slider(
                value: _slideCount.toDouble(),
                min: 3,
                max: 30,
                divisions: 27,
                label: '$_slideCount',
                activeColor: RihabColors.pink,
                onChanged: (v) => setState(() => _slideCount = v.round()),
              ),
              Text('الوقت المتاح: $_availableMinutes دقيقة',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Slider(
                value: _availableMinutes.toDouble(),
                min: 5,
                max: 60,
                divisions: 55,
                label: '$_availableMinutes',
                activeColor: RihabColors.pink,
                onChanged: (v) => setState(() => _availableMinutes = v.round()),
              ),
              const Text(
                'عناوين / نصوص الشرائح (اختياري — الصقيها لتحليل أدق):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _slidesTextController,
                maxLines: 6,
                decoration: const InputDecoration(
                  hintText: 'الشريحة 1: العنوان...\nالشريحة 2: المشكلة...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: _loading ? 'جارٍ التحليل…' : 'حلّلي عرضي بالتفصيل 🔬',
                icon: Icons.analytics_outlined,
                onPressed: _loading ? null : _analyze,
              ),
            ],
          ),
        ),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(),
            ),
          ),
        if (_result != null && analysis != null) ...[
          if (_result!.note != null)
            _WhiteCard(
              child: Text(
                '💡 ${_result!.note!}',
                style: const TextStyle(height: 1.7, color: RihabColors.textMuted),
              ),
            ),
          _WhiteCard(
            child: Column(
              children: [
                Text(
                  '${analysis.overallScore} / 100',
                  style: const TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.bold,
                    color: RihabColors.pink,
                  ),
                ),
                const Text(
                  'النتيجة الإجمالية للعرض',
                  style: TextStyle(color: RihabColors.textMuted),
                ),
                const SizedBox(height: 12),
                ...analysis.scores.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 110,
                          child: Text(s.axis,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: s.score / 100,
                            backgroundColor: RihabColors.pinkBg,
                            color: RihabColors.pink,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('${s.score}',
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '🤖 بواسطة: ${_result!.providerLabel}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: RihabColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          _axisCard('📖 تحليل المحتوى', analysis.content),
          _axisCard('📊 تحليل كل شريحة', analysis.slides),
          _axisCard('🎨 تحليل التصميم', analysis.design),
          _axisCard('🎤 تحليل الإلقاء والوقت', analysis.delivery),
          _axisCard('👥 تحليل الجمهور', analysis.audience),
          if (analysis.strengths.isNotEmpty)
            _listCard('💪 نقاط القوة', analysis.strengths, Colors.green),
          if (analysis.weaknesses.isNotEmpty)
            _listCard('⚠️ نقاط الضعف', analysis.weaknesses, RihabColors.pink),
          if (analysis.fixes.isNotEmpty)
            _listCard('🛠️ الإصلاحات المقترحة (ماذا تغيّرين بالضبط؟)',
                analysis.fixes, const Color(0xFF00897B)),
          Row(
            children: [
              Expanded(
                child: GradientButton(
                  label: 'نسخ التقرير كاملاً',
                  icon: Icons.copy,
                  onPressed: () => copyText(
                    context,
                    analysis.toFormattedText(_topicController.text.trim()),
                    'تم نسخ التقرير كاملاً 🌸',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () => Share.share(
                  analysis.toFormattedText(_topicController.text.trim()),
                  subject: 'تحليل عرض: ${_topicController.text.trim()}',
                ),
                icon: const Icon(Icons.share),
                label: const Text('مشاركة'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: RihabColors.pink,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _axisCard(String title, String text) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(height: 1.8)),
        ],
      ),
    );
  }

  Widget _listCard(String title, List<String> items, Color accent) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: accent)),
          const SizedBox(height: 8),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🌸 ', style: TextStyle(fontSize: 14)),
                  Expanded(
                    child: Text(item, style: const TextStyle(height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
