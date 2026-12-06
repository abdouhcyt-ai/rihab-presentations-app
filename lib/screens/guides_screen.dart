// شاشة «أسرار التصميم» — التصميم الذكي + سرد القصة + العرض غير الخطي.
import 'package:flutter/material.dart';
import '../guides_data.dart';
import '../ui_kit.dart';

class GuidesScreen extends StatelessWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('💡 أسرار التصميم'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        itemCount: designGuides.length,
        itemBuilder: (context, i) {
          final guide = designGuides[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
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
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: RihabColors.lavenderBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(guide.emoji, style: const TextStyle(fontSize: 26)),
                ),
              ),
              title: Text(
                guide.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: RihabColors.textDark,
                ),
              ),
              subtitle: Text(
                guide.subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: RihabColors.textMuted,
                  height: 1.5,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_left,
                color: RihabColors.textMuted,
              ),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => GuideDetailScreen(guide: guide),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class GuideDetailScreen extends StatelessWidget {
  final DesignGuide guide;

  const GuideDetailScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: Text('${guide.emoji} ${guide.title}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: RihabColors.pinkGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              guide.intro,
              style: const TextStyle(
                fontSize: 15,
                height: 1.8,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 18),
          ...guide.tips.map(
            (tip) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF0D6DE)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tip.emoji, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tip.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: RihabColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          tip.text,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.7,
                            color: RihabColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: RihabColors.gold.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '✨ ${guide.exampleTitle}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: RihabColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  guide.exampleBody,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.8,
                    color: RihabColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
