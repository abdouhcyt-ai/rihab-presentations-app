// شاشة القفل بكلمة المرور — تظهر عند كل تشغيل للتطبيق.
// كلمة المرور الافتراضية تُزرع في shared_preferences عند أول تشغيل،
// ويمكن تغييرها من الإعدادات. لا قفل نهائي بعد محاولات خاطئة.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ui_kit.dart';

const String kLockPasswordKey = 'rihab_lock_password';
const String kDefaultLockPassword = 'كعبورة';

/// يقرأ كلمة المرور المحفوظة، ويزرع الافتراضية عند أول تشغيل.
Future<String> getLockPassword(SharedPreferences prefs) async {
  final saved = prefs.getString(kLockPasswordKey);
  if (saved == null || saved.isEmpty) {
    await prefs.setString(kLockPasswordKey, kDefaultLockPassword);
    return kDefaultLockPassword;
  }
  return saved;
}

class LockScreen extends StatefulWidget {
  final VoidCallback onUnlocked;

  const LockScreen({super.key, required this.onUnlocked});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _obscure = true;
  bool _error = false;
  int _attempts = 0;
  late final AnimationController _shakeController;
  late final Animation<double> _shake;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _shake = Tween<double>(begin: 0, end: 1).animate(_shakeController);
  }

  @override
  void dispose() {
    _controller.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _tryUnlock() async {
    final prefs = await SharedPreferences.getInstance();
    final correct = await getLockPassword(prefs);
    final entered = _controller.text.trim();
    if (entered == correct) {
      widget.onUnlocked();
    } else {
      setState(() {
        _error = true;
        _attempts++;
      });
      _shakeController.forward(from: 0);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: RihabColors.softGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    gradient: RihabColors.pinkGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: RihabColors.pink.withValues(alpha: 0.35),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🔐', style: TextStyle(fontSize: 48)),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  '🌸 رحاب للعروض التقديمية 🌸',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: RihabColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'تطبيقك محمي بكلمة مرور\nأدخليها للمتابعة يا جميلة 💗',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: RihabColors.textMuted,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                AnimatedBuilder(
                  animation: _shake,
                  builder: (context, child) {
                    // اهتزاز خفيف يميناً ويساراً عند الخطأ.
                    final offset = _error
                        ? 10 * (1 - _shake.value) * _shake.value * 4
                        : 0.0;
                    return Transform.translate(
                      offset: Offset(offset, 0),
                      child: child,
                    );
                  },
                  child: TextField(
                    controller: _controller,
                    obscureText: _obscure,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18),
                    decoration: InputDecoration(
                      hintText: 'كلمة المرور',
                      hintStyle: const TextStyle(color: RihabColors.textMuted),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide(
                          color: _error
                              ? Colors.red.shade300
                              : const Color(0xFFF0D6DE),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide(
                          color: _error
                              ? Colors.red.shade300
                              : const Color(0xFFF0D6DE),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(
                          color: RihabColors.pink,
                          width: 2,
                        ),
                      ),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: RihabColors.pink,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() => _obscure = !_obscure);
                        },
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: RihabColors.textMuted,
                        ),
                      ),
                    ),
                    onSubmitted: (_) => _tryUnlock(),
                  ),
                ),
                if (_error) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'كلمة المرور غير صحيحة، حاولي مرة أخرى 🌸'
                      '${_attempts > 1 ? ' (المحاولة $_attempts)' : ''}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: GradientButton(
                    label: 'دخول ✨',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: _tryUnlock,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'لا تقلقي — لا يوجد قفل نهائي بعد المحاولات الخاطئة 💗',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: RihabColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
