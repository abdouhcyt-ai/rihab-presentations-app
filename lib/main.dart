// رحاب للعروض التقديمية 🌸
// تطبيق أنثوي متخصص في العروض التقديمية فقط:
// دورة PowerPoint + ذكاء اصطناعي لصنع العروض (Gamma) + ثيمات وقوالب
// + أسرار التصميم + النص القوي — مع شاشة قفل بكلمة مرور عند كل تشغيل.
import 'package:flutter/material.dart';
import 'course_data.dart';
import 'ui_kit.dart';
import 'screens/lock_screen.dart';
import 'screens/course_screen.dart';
import 'screens/ai_screen.dart';
import 'screens/inspire_screen.dart';
import 'screens/tools_screen.dart';
import 'screens/guides_screen.dart';
import 'screens/prompts_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const RihabApp());
}

class RihabApp extends StatelessWidget {
  const RihabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'رحاب للعروض التقديمية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Tajawal',
        colorScheme: ColorScheme.fromSeed(
          seedColor: RihabColors.pink,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: RihabColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: RihabColors.textDark,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: RihabColors.textDark,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: RihabColors.textDark),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: _RootGate(),
      ),
    );
  }
}

/// بوابة القفل: عند كل تشغيل تظهر شاشة القفل أولاً،
/// ولا يمكن الوصول لأي شاشة أخرى دون كلمة المرور الصحيحة.
class _RootGate extends StatefulWidget {
  const _RootGate();

  @override
  State<_RootGate> createState() => _RootGateState();
}

class _RootGateState extends State<_RootGate> {
  bool _unlocked = false;

  @override
  Widget build(BuildContext context) {
    if (!_unlocked) {
      return LockScreen(onUnlocked: () => setState(() => _unlocked = true));
    }
    return const MainShell();
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  late final List<Widget> _tabs = [
    HomeScreen(onGoToTab: (i) => setState(() => _tab = i)),
    const CourseScreen(),
    const AiScreen(),
    const InspireScreen(),
    const ToolsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _tab, children: _tabs),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: RihabColors.pink.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _tab,
          onTap: (i) => setState(() => _tab = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: RihabColors.pink,
          unselectedItemColor: RihabColors.textMuted,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.school_outlined),
              activeIcon: Icon(Icons.school),
              label: 'الدورة',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_awesome_outlined),
              activeIcon: Icon(Icons.auto_awesome),
              label: 'الذكاء ✨',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.palette_outlined),
              activeIcon: Icon(Icons.palette),
              label: 'القوالب',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.build_outlined),
              activeIcon: Icon(Icons.build),
              label: 'أدوات',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onGoToTab;

  const HomeScreen({super.key, required this.onGoToTab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: RihabColors.softGradient),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            children: [
              // الترحيب.
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: RihabColors.pinkGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: RihabColors.pink.withValues(alpha: 0.3),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Text('🌸', style: TextStyle(fontSize: 34)),
                        SizedBox(width: 8),
                        Text('🎀', style: TextStyle(fontSize: 30)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'أهلاً بكِ في رحاب 💗',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'تعلّمي PowerPoint من الصفر، واصنعي عروضاً ساحرة بالذكاء الاصطناعي ✨',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _heroStat('${powerPointCourse.length}', 'فصول'),
                        const SizedBox(width: 8),
                        _heroStat('$totalLessons', 'درساً'),
                        const SizedBox(width: 8),
                        _heroStat('11', 'ثيماً'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // إجراءات سريعة.
              const SectionTitle(title: '✨ ابدئي من هنا'),
              const SizedBox(height: 12),
              _HomeCard(
                emoji: '📚',
                title: 'دورة PowerPoint من الصفر',
                subtitle:
                    '8 فصول و$totalLessons درساً خطوة بخطوة مع تمارين عملية',
                color: RihabColors.pink,
                onTap: () => onGoToTab(1),
              ),
              _HomeCard(
                emoji: '✨',
                title: 'اصنعي عرضاً بالذكاء الاصطناعي',
                subtitle: 'اكتبي الموضوع، اختاري ثيماً، واحصلي على عرض كامل بضغطة واحدة',
                color: const Color(0xFFAB47BC),
                onTap: () => onGoToTab(2),
              ),
              _HomeCard(
                emoji: '🎀',
                title: 'قوالب وثيمات جاهزة',
                subtitle: '10 تخطيطات شرائح + 11 ثيماً + أزواج خطوط وألوان متناسقة',
                color: const Color(0xFF7E57C2),
                onTap: () => onGoToTab(3),
              ),
              _HomeCard(
                emoji: '💡',
                title: 'أسرار التصميم',
                subtitle: 'التصميم الذكي، سرد القصة، وخريطة العرض غير الخطي',
                color: const Color(0xFF43A047),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const GuidesScreen()),
                  );
                },
              ),
              _HomeCard(
                emoji: '✍️',
                title: 'كيف تكتبين نصاً قوياً؟',
                subtitle: 'الصيغة الذهبية + صانع النص القوي + 10 نصوص جاهزة للنسخ',
                color: const Color(0xFFFF7043),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const PromptsScreen()),
                  );
                },
              ),
              _HomeCard(
                emoji: '🛠️',
                title: 'أدوات مساعدة',
                subtitle:
                    '13 أداة عملية: مؤقت تدريب، خطة عمل، تحليل عرض كامل، ألوان، أسئلة متوقعة…',
                color: const Color(0xFF00897B),
                onTap: () => onGoToTab(4),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: RihabColors.gold.withValues(alpha: 0.4),
                  ),
                ),
                child: const Text(
                  '💛 تذكير لطيف: العرض الجميل يبدأ بفكرة واضحة، وينتهي بجمهور سعيد. أنتِ قادرة على ذلك! 🌸',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heroStat(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _HomeCard({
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
