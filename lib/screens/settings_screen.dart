// شاشة الإعدادات: مفتاح Gemini API + تغيير كلمة مرور القفل + عن التطبيق.
// لا يُعرض المفتاح ولا كلمة المرور في أي نص ظاهر خارج حقول الإدخال هنا.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ui_kit.dart';
import 'lock_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _apiKeyController = TextEditingController();
  final _currentPwController = TextEditingController();
  final _newPwController = TextEditingController();
  final _confirmPwController = TextEditingController();
  bool _showKey = false;
  bool _keySaved = false;

  @override
  void initState() {
    super.initState();
    _loadKey();
  }

  Future<void> _loadKey() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString('gemini_api_key') ?? '';
    if (mounted) {
      setState(() {
        _apiKeyController.text = key;
        _keySaved = key.isNotEmpty;
      });
    }
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    _currentPwController.dispose();
    _newPwController.dispose();
    _confirmPwController.dispose();
    super.dispose();
  }

  Future<void> _saveKey() async {
    final prefs = await SharedPreferences.getInstance();
    final key = _apiKeyController.text.trim();
    await prefs.setString('gemini_api_key', key);
    if (!mounted) return;
    setState(() => _keySaved = key.isNotEmpty);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم حفظ المفتاح بنجاح 🌸'),
        backgroundColor: RihabColors.pink,
      ),
    );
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
            title: '🤖 مفتاح Gemini API',
            subtitle: 'لتشغيل الذكاء الاصطناعي في التطبيق',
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'كيف تحصلين على مفتاح مجاني؟',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  '1- افتحي المتصفح واذهبي إلى: aistudio.google.com\n'
                  '2- سجّلي الدخول بحساب Google\n'
                  '3- اضغطي "Get API key" ثم "Create API key"\n'
                  '4- انسخي المفتاح والصقيه هنا واحفظيه\n'
                  'المفتاح مجاني بحدود يومية، ويُحفظ على هاتفك فقط ولا يراه أحد.',
                  style: TextStyle(fontSize: 14, height: 1.8),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _apiKeyController,
                        obscureText: !_showKey,
                        decoration: InputDecoration(
                          hintText: 'الصقي مفتاح Gemini هنا',
                          filled: true,
                          fillColor: RihabColors.background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xFFF0D6DE),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => setState(() => _showKey = !_showKey),
                      icon: Icon(
                        _showKey
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: RihabColors.pink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    label: _keySaved ? 'تحديث المفتاح 💗' : 'حفظ المفتاح 🌸',
                    icon: Icons.key,
                    onPressed: _saveKey,
                  ),
                ),
                if (_keySaved) ...[
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'المفتاح محفوظ — الذكاء الاصطناعي جاهز ✨',
                        style: TextStyle(color: Colors.green, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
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
                  'الإصدار 1.0.0 • تعلّم PowerPoint وصناعة العروض بالذكاء الاصطناعي',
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
