// شاشة الإلهام — معرض قوالب التخطيطات الجاهزة (Canva) + معرض الثيمات
// الموسّع (Slidesgo) + أزواج الخطوط والألوان المتناسقة.
import 'package:flutter/material.dart';
import '../templates_data.dart';
import '../themes_data.dart';
import '../ui_kit.dart';

class InspireScreen extends StatefulWidget {
  const InspireScreen({super.key});

  @override
  State<InspireScreen> createState() => _InspireScreenState();
}

class _InspireScreenState extends State<InspireScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('🎀 قوالب وثيمات جاهزة'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
        bottom: TabBar(
          controller: _tabController,
          labelColor: RihabColors.pink,
          unselectedLabelColor: RihabColors.textMuted,
          indicatorColor: RihabColors.pink,
          tabs: const [
            Tab(text: '📑 تخطيطات'),
            Tab(text: '🎨 ثيمات'),
            Tab(text: '🔤 خطوط وألوان'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _layoutsTab(),
          _themesTab(),
          _pairsTab(),
        ],
      ),
    );
  }

  Widget _layoutsTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      itemCount: slideLayouts.length,
      itemBuilder: (context, i) {
        final layout = slideLayouts[i];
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
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: RihabColors.pinkBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        layout.emoji,
                        style: const TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          layout.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: RihabColors.textDark,
                          ),
                        ),
                        Text(
                          'الأفضل لـ: ${layout.bestFor}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: RihabColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => copyText(
                      context,
                      '${layout.name}\n${layout.description}\nالبنية: ${layout.structure}\nمثال: ${layout.example}',
                      'تم نسخ فكرة التخطيط 🌸',
                    ),
                    icon: const Icon(Icons.copy, color: RihabColors.pink),
                    tooltip: 'نسخ',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                layout.description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: RihabColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RihabColors.lavenderBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'البنية: ${layout.structure}',
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: RihabColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'مثال: ${layout.example}',
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: RihabColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _themesTab() {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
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
          selected: false,
          onTap: () {
            showDialog<void>(
              context: context,
              builder: (ctx) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                title: Text(theme.name),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(theme.description,
                        style: const TextStyle(height: 1.6)),
                    const SizedBox(height: 10),
                    Text('الأفضل لـ: ${theme.bestFor}',
                        style: const TextStyle(height: 1.6)),
                    const SizedBox(height: 10),
                    Text('الخط المقترح: ${theme.fontName}',
                        style: const TextStyle(height: 1.6)),
                    const SizedBox(height: 10),
                    Text(
                      'جرّبي هذا الثيم في شاشة الذكاء الاصطناعي وسيولّد عرضك بألوانه 🌸',
                      style: TextStyle(
                        color: theme.primary,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text(
                      'حسناً 💗',
                      style: TextStyle(color: RihabColors.pink),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _pairsTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
      itemCount: fontColorPairs.length,
      itemBuilder: (context, i) {
        final pair = fontColorPairs[i];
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
                  Text(pair.emoji, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      pair.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: RihabColors.textDark,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => copyText(
                      context,
                      '${pair.name}\nخط العناوين: ${pair.headingFont}\nخط النص: ${pair.bodyFont}\nالألوان: ${pair.colors}',
                      'تم نسخ الزوج 🌸',
                    ),
                    icon: const Icon(Icons.copy, color: RihabColors.pink),
                    tooltip: 'نسخ',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('خط العناوين: ${pair.headingFont}',
                  style: const TextStyle(height: 1.6)),
              Text('خط النص: ${pair.bodyFont}',
                  style: const TextStyle(height: 1.6)),
              Text('الألوان: ${pair.colors}',
                  style: const TextStyle(height: 1.6)),
              const SizedBox(height: 6),
              Text(
                pair.mood,
                style: const TextStyle(
                  color: RihabColors.pink,
                  fontWeight: FontWeight.bold,
                  height: 1.6,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
