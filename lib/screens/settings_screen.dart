// شاشة الإعدادات: مزودو الذكاء الثلاثة (Gemini / Groq / OpenRouter) مع قوائم
// مفاتيح لكل مزود + تغيير كلمة مرور القفل + عن التطبيق.
// لا يُعرض أي مفتاح كاملاً خارج حقول الإدخال هنا، والمفاتيح تُحفظ على الهاتف فقط.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ai_service.dart';
import '../ui_kit.dart';
import 'lock_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _currentPwController = TextEditingController();
  final _newPwController = TextEditingController();
  final _confirmPwController = TextEditingController();

  // حقل إضافة مفتاح + إظهار/إخفاء لكل مزود.
  final Map<AiProvider, TextEditingController> _addKeyControllers = {
    for (final p in AiProvider.values) p: TextEditingController(),
  };
  final Map<AiProvider, bool> _showAddKey = {
    for (final p in AiProvider.values) p: false,
  };

  AiProvider _preferred = AiProvider.gemini;
  Map<AiProvider, List<String>> _keys = {
    for (final p in AiProvider.values) p: <String>[],
  };
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final settings = await AiSettings.load(prefs);
    if (!mounted) return;
    setState(() {
      _preferred = settings.preferred;
      _keys = settings.keys;
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _currentPwController.dispose();
    _newPwController.dispose();
    _confirmPwController.dispose();
    for (final c in _addKeyControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _selectProvider(AiProvider provider) async {
    final prefs = await SharedPreferences.getInstance();
    await AiSettings(preferred: _preferred, keys: _keys)
        .savePreferred(prefs, provider);
    if (!mounted) return;
    setState(() => _preferred = provider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('المزود المفضل الآن: ${provider.label} 🌸'),
        backgroundColor: RihabColors.pink,
      ),
    );
  }

  Future<void> _addKey(AiProvider provider) async {
    final value = _addKeyControllers[provider]!.text.trim();
    if (value.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final list = List<String>.from(_keys[provider] ?? <String>[]);
    if (list.contains(value)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('هذا المفتاح موجود بالفعل 🌸'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    list.add(value);
    await AiSettings(preferred: _preferred, keys: _keys)
        .saveKeys(prefs, provider, list);
    _addKeyControllers[provider]!.clear();
    if (!mounted) return;
    setState(() => _keys[provider] = list);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تمت إضافة مفتاح ${provider.label} بنجاح 🌸'),
        backgroundColor: RihabColors.pink,
      ),
    );
  }

  Future<void> _removeKey(AiProvider provider, String key) async {
    final prefs = await SharedPreferences.getInstance();
    final list = List<String>.from(_keys[provider] ?? <String>[])
      ..remove(key);
    await AiSettings(preferred: _preferred, keys: _keys)
        .saveKeys(prefs, provider, list);
    if (!mounted) return;
    setState(() => _keys[provider] = list);
  }

  String _maskKey(String key) {
    if (key.length <= 8) return '••••••••';
    return '${key.substring(0, 4)}…${key.substring(key.length - 4)}';
  }

  Future<void> _changePassword() async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getLockPassword(prefs);
    final enteredCurrent = _currentPwController.text.trim();
    final newPw = _newPwController.text.trim();
    final confirm = _confirmPwController.text.trim();

    String? error;
    if (enteredCurrent != current) {
      error = 'كلمة المرور الحالية غير صحيحة 🌸';
    } else if (newPw.length < 4) {
      error = 'كلمة المرور الجديدة قصيرة — 4 أحرف على الأقل';
    } else if (newPw != confirm) {
      error = 'تأكيد كلمة المرور لا يطابق الجديدة';
    }

    if (error != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red.shade400),
      );
      return;
    }

    await prefs.setString(kLockPasswordKey, newPw);
    _currentPwController.clear();
    _newPwController.clear();
    _confirmPwController.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم تغيير كلمة المرور بنجاح 🔐'),
        backgroundColor: RihabColors.pink,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('⚙️ الإعدادات'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        children: [
          const SectionTitle(
            title: '🤖 مزودو الذكاء الاصطناعي',
            subtitle: 'ثلاثة مزودين مجانيين — عند بلوغ حد أحدهم ينتقل التطبيق تلقائياً إلى التالي',
          ),
          const SizedBox(height: 10),
          const Text(
            'المزود المفضل (يُجرَّب أولاً):',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: AiProvider.values.map((p) {
              final selected = _preferred == p;
              return ChoiceChip(
                label: Text(p.label),
                selected: selected,
                onSelected: (_) => _selectProvider(p),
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
          if (!_loaded)
            const Center(
              child: CircularProgressIndicator(color: RihabColors.pink),
            )
          else
            ...AiProvider.values.map(_providerCard),
          const SizedBox(height: 22),
          const SectionTitle(
            title: '🔐 تغيير كلمة مرور القفل',
            subtitle: 'كلمة المرور تحمي التطبيق عند كل تشغيل',
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF0D6DE)),
            ),
            child: Column(
              children: [
                _passwordField(_currentPwController, 'كلمة المرور الحالية'),
                const SizedBox(height: 10),
                _passwordField(_newPwController, 'كلمة المرور الجديدة'),
                const SizedBox(height: 10),
                _passwordField(_confirmPwController, 'تأكيد كلمة المرور الجديدة'),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    label: 'تغيير كلمة المرور 🔐',
                    icon: Icons.lock,
                    onPressed: _changePassword,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: RihabColors.lavenderBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Text('🌸', style: TextStyle(fontSize: 32)),
                SizedBox(height: 8),
                Text(
                  'رحاب للعروض التقديمية',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: RihabColors.textDark,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'الإصدار 1.0.1 • تعلّم PowerPoint وصناعة العروض بالذكاء الاصطناعي',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: RihabColors.textMuted,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _providerCard(AiProvider provider) {
    final keys = _keys[provider] ?? <String>[];
    final howTo = switch (provider) {
      AiProvider.gemini =>
        'مجاني من Google AI Studio:\n1- افتحي: aistudio.google.com\n2- اضغطي "Get API key" ثم "Create API key"\n3- انسخي المفتاح والصقيه هنا',
      AiProvider.groq =>
        'مجاني وسريع من Groq:\n1- افتحي: console.groq.com\n2- سجّلي الدخول وأنشئي مفتاحاً من "API Keys"\n3- انسخي المفتاح والصقيه هنا (بلا بطاقة بنكية)',
      AiProvider.openRouter =>
        'نماذج مجانية من OpenRouter:\n1- افتحي: openrouter.ai/keys\n2- سجّلي الدخول وأنشئي مفتاحاً\n3- انسخي المفتاح والصقيه هنا (بلا بطاقة بنكية)',
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _preferred == provider
              ? RihabColors.pink
              : const Color(0xFFF0D6DE),
          width: _preferred == provider ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '🤖 ${provider.label}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 8),
              if (_preferred == provider)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: RihabColors.pinkBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'المفضل 💗',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: RihabColors.pink,
                    ),
                  ),
                ),
              const Spacer(),
              Text(
                '${keys.length} مفتاح',
                style: const TextStyle(
                  fontSize: 12,
                  color: RihabColors.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            howTo,
            style: const TextStyle(fontSize: 13, height: 1.8),
          ),
          if (keys.isNotEmpty) ...[
            const SizedBox(height: 10),
            ...keys.map((key) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.key,
                          size: 16, color: RihabColors.pink),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _maskKey(key),
                          style: const TextStyle(fontSize: 14),
                          textDirection: TextDirection.ltr,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _removeKey(provider, key),
                        icon: const Icon(Icons.delete_outline,
                            color: Colors.red, size: 20),
                        tooltip: 'حذف المفتاح',
                      ),
                    ],
                  ),
                )),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _addKeyControllers[provider],
                  obscureText: !_showAddKey[provider]!,
                  decoration: InputDecoration(
                    hintText: 'الصقي مفتاح ${provider.label} جديد هنا',
                    filled: true,
                    fillColor: RihabColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: Color(0xFFF0D6DE)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () => setState(
                    () => _showAddKey[provider] = !_showAddKey[provider]!),
                icon: Icon(
                  _showAddKey[provider]!
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: RihabColors.pink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: 'إضافة مفتاح ${provider.label} 🌸',
              icon: Icons.add,
              onPressed: () => _addKey(provider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _passwordField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: RihabColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFF0D6DE)),
        ),
        prefixIcon: const Icon(Icons.lock_outline, color: RihabColors.pink),
      ),
    );
  }
}
