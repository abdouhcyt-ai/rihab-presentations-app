// عناصر واجهة مشتركة بالتصميم الأنثوي: أزرار متدرجة، بطاقات، عناوين أقسام،
// بطاقة ثيم مع معاينة مصغّرة لشريحة، وبطاقة شريحة مولّدة بالثيم المختار.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'themes_data.dart';
import 'ai_service.dart';

/// ألوان التطبيق الأنثوية.
class RihabColors {
  static const Color pink = Color(0xFFEC407A);
  static const Color pinkLight = Color(0xFFF48FB1);
  static const Color pinkBg = Color(0xFFFCE4EC);
  static const Color lavender = Color(0xFFB39DDB);
  static const Color lavenderBg = Color(0xFFEDE7F6);
  static const Color gold = Color(0xFFC9A227);
  static const Color background = Color(0xFFFFF8FA);
  static const Color textDark = Color(0xFF4A2A35);
  static const Color textMuted = Color(0xFF8A6D7B);

  static const LinearGradient pinkGradient = LinearGradient(
    colors: [Color(0xFFEC407A), Color(0xFFAB47BC)],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  static const LinearGradient softGradient = LinearGradient(
    colors: [Color(0xFFFCE4EC), Color(0xFFEDE7F6), Color(0xFFFFF8E1)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// زر متدرج وردي/لافندر.
class GradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool small;

  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RihabColors.pinkGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: RihabColors.pink.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(
            vertical: small ? 10 : 15,
            horizontal: small ? 14 : 22,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: small ? 16 : 20, color: Colors.white),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: small ? 14 : 17,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// عنوان قسم مع إيموجي.
class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: RihabColors.textDark,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: const TextStyle(
              fontSize: 14,
              color: RihabColors.textMuted,
            ),
          ),
        ],
      ],
    );
  }
}

/// نسخ نص إلى الحافظة مع رسالة تأكيد لطيفة.
Future<void> copyText(BuildContext context, String text, [String? message]) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message ?? 'تم النسخ بنجاح 🌸'),
      backgroundColor: RihabColors.pink,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

/// بطاقة ثيم مع معاينة مصغّرة لشريحة بألوانه.
class ThemeCard extends StatelessWidget {
  final PresentationTheme theme;
  final bool selected;
  final VoidCallback onTap;

  const ThemeCard({
    super.key,
    required this.theme,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? RihabColors.pink : const Color(0xFFF0D6DE),
            width: selected ? 2.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: RihabColors.pink.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // معاينة مصغّرة لشريحة بألوان الثيم.
            Container(
              height: 92,
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(19),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70,
                    height: 9,
                    decoration: BoxDecoration(
                      color: theme.primary,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 110,
                    height: 6,
                    decoration: BoxDecoration(
                      color: theme.accent.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 90,
                    height: 6,
                    decoration: BoxDecoration(
                      color: theme.accent.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: theme.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.favorite,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: theme.accent.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          theme.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: RihabColors.textDark,
                          ),
                        ),
                      ),
                      if (selected)
                        const Icon(
                          Icons.check_circle,
                          color: RihabColors.pink,
                          size: 20,
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    theme.bestFor,
                    style: const TextStyle(
                      fontSize: 11,
                      color: RihabColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _colorDot(theme.primary),
                      _colorDot(theme.accent),
                      _colorDot(theme.background),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'خط: ${theme.fontName}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: RihabColors.textMuted,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorDot(Color color) {
    return Container(
      width: 16,
      height: 16,
      margin: const EdgeInsetsDirectional.only(end: 4),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black12),
      ),
    );
  }
}

/// بطاقة شريحة مولّدة، معروضة بألوان الثيم المختار.
class GeneratedSlideCard extends StatelessWidget {
  final GeneratedSlide slide;
  final int number;
  final PresentationTheme theme;

  const GeneratedSlideCard({
    super.key,
    required this.slide,
    required this.number,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.primary.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: theme.primary.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.primary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(19),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'الشريحة $number',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    slide.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => copyText(
                    context,
                    slide.toFormattedText(number),
                    'تم نسخ الشريحة $number 🌸',
                  ),
                  icon: const Icon(Icons.copy, color: Colors.white, size: 18),
                  tooltip: 'نسخ الشريحة',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _chip('🎨 التخطيط: ${slide.layout}', theme),
                const SizedBox(height: 10),
                ...slide.points.map(
                  (p) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🌸 ',
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.primary,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            p,
                            style: TextStyle(
                              fontSize: 15,
                              color: theme.textColor,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _infoRow('🖼️', 'المحتوى البصري:', slide.visual, theme),
                const SizedBox(height: 6),
                _infoRow('💡', 'نصيحة تصميم:', slide.designTip, theme),
                if (slide.speakerNote.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  _infoRow('🎤', 'ملاحظات المتحدث:', slide.speakerNote, theme),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, PresentationTheme theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: theme.primary,
        ),
      ),
    );
  }

  Widget _infoRow(
    String emoji,
    String label,
    String value,
    PresentationTheme theme,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: theme.primary,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 13, color: theme.textColor, height: 1.5),
          ),
        ),
      ],
    );
  }
}
