// ثيمات العروض التقديمية — ألوان وخطوط كل ثيم.
// كل ثيم: اسم، إيموجي، وصف، لون رئيسي، لون ثانوي، لون خلفية، لون نص،
/// واسم الخط المقترح، ونوع العرض المناسب له.
import 'package:flutter/material.dart';

class PresentationTheme {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final Color primary;
  final Color accent;
  final Color background;
  final Color textColor;
  final Color cardColor;
  final String fontName;
  final String bestFor;
  final bool dark;

  const PresentationTheme({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.primary,
    required this.accent,
    required this.background,
    required this.textColor,
    required this.cardColor,
    required this.fontName,
    required this.bestFor,
    this.dark = false,
  });
}

const List<PresentationTheme> presentationThemes = [
  PresentationTheme(
    id: 'pink',
    name: 'وردي أنثوي 🌸',
    emoji: '🌸',
    description: 'ناعم ورقيق، مثالي للعروض الشخصية والتعليمية',
    primary: Color(0xFFEC407A),
    accent: Color(0xFFF48FB1),
    background: Color(0xFFFCE4EC),
    textColor: Color(0xFF4A2A35),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'عروض شخصية وتعليمية',
  ),
  PresentationTheme(
    id: 'darkblue',
    name: 'أزرق داكن 💙',
    emoji: '💙',
    description: 'احترافي وقوي، مثالي للجامعة والأعمال',
    primary: Color(0xFF0D47A1),
    accent: Color(0xFF42A5F5),
    background: Color(0xFF0A2540),
    textColor: Colors.white,
    cardColor: Color(0xFF14365C),
    fontName: 'Tajawal',
    bestFor: 'عروض جامعية وأعمال',
    dark: true,
  ),
  PresentationTheme(
    id: 'gold',
    name: 'ذهبي فاخر ✨',
    emoji: '✨',
    description: 'فخامة وأناقة، مثالي للمناسبات والعروض الرسمية',
    primary: Color(0xFFB8860B),
    accent: Color(0xFFD4AF37),
    background: Color(0xFF1A1A1A),
    textColor: Color(0xFFF5E6C8),
    cardColor: Color(0xFF2A2418),
    fontName: 'Tajawal',
    bestFor: 'مناسبات وعروض رسمية',
    dark: true,
  ),
  PresentationTheme(
    id: 'green',
    name: 'أخضر ناعم 🌿',
    emoji: '🌿',
    description: 'هادئ وطبيعي، مثالي للصحة والبيئة',
    primary: Color(0xFF43A047),
    accent: Color(0xFFA5D6A7),
    background: Color(0xFFE8F5E9),
    textColor: Color(0xFF1B3A1F),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'صحة وبيئة وطبيعة',
  ),
  PresentationTheme(
    id: 'purple',
    name: 'بنفسجي 💜',
    emoji: '💜',
    description: 'إبداعي وحالم، مثالي للفن والتصميم',
    primary: Color(0xFF7E57C2),
    accent: Color(0xFFB39DDB),
    background: Color(0xFFEDE7F6),
    textColor: Color(0xFF2D1B4E),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'فن وإبداع وتصميم',
  ),
  PresentationTheme(
    id: 'simple',
    name: 'بسيط أبيض 🤍',
    emoji: '🤍',
    description: 'نظيف وبسيط، المحتوى هو البطل',
    primary: Color(0xFF616161),
    accent: Color(0xFF9E9E9E),
    background: Colors.white,
    textColor: Color(0xFF212121),
    cardColor: Color(0xFFF5F5F5),
    fontName: 'Tajawal',
    bestFor: 'أي عرض — بساطة وأناقة',
  ),
  PresentationTheme(
    id: 'university',
    name: 'جامعي 🎓',
    emoji: '🎓',
    description: 'رصين وأكاديمي، مثالي لمشاريع التخرج والمحاضرات',
    primary: Color(0xFF1B3A5C),
    accent: Color(0xFFC9A227),
    background: Color(0xFFEFF3F8),
    textColor: Color(0xFF16283C),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'مشاريع تخرج ومحاضرات',
  ),
  PresentationTheme(
    id: 'medical',
    name: 'طبي 🩺',
    emoji: '🩺',
    description: 'نظيف وموثوق، مثالي للعروض الطبية والصحية',
    primary: Color(0xFF00897B),
    accent: Color(0xFF4DB6AC),
    background: Color(0xFFE0F2F1),
    textColor: Color(0xFF0D3B36),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'طب وصحة وتمريض',
  ),
  PresentationTheme(
    id: 'tech',
    name: 'تقني 💻',
    emoji: '💻',
    description: 'عصري وذكي، مثالي للتقنية والبرمجة',
    primary: Color(0xFF00ACC1),
    accent: Color(0xFF4DD0E1),
    background: Color(0xFF0F2027),
    textColor: Colors.white,
    cardColor: Color(0xFF1B323C),
    fontName: 'Tajawal',
    bestFor: 'تقنية وبرمجة وذكاء اصطناعي',
    dark: true,
  ),
  PresentationTheme(
    id: 'business',
    name: 'أعمال 💼',
    emoji: '💼',
    description: 'جاد وموثوق، مثالي للشركات وريادة الأعمال',
    primary: Color(0xFF37474F),
    accent: Color(0xFFB0A06A),
    background: Color(0xFFECEFF1),
    textColor: Color(0xFF1C262B),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'شركات وريادة أعمال',
  ),
  PresentationTheme(
    id: 'kids',
    name: 'تعليمي للأطفال 🧒',
    emoji: '🧒',
    description: 'مرح وملوّن، مثالي لتعليم الأطفال',
    primary: Color(0xFFFF7043),
    accent: Color(0xFFFFD54F),
    background: Color(0xFFFFF3E0),
    textColor: Color(0xFF4E342E),
    cardColor: Colors.white,
    fontName: 'Tajawal',
    bestFor: 'تعليم الأطفال والمدارس',
  ),
];

/// ثيم افتراضي (الوردي الأنثوي).
const PresentationTheme defaultTheme = PresentationTheme(
  id: 'pink',
  name: 'وردي أنثوي 🌸',
  emoji: '🌸',
  description: 'ناعم ورقيق، مثالي للعروض الشخصية والتعليمية',
  primary: Color(0xFFEC407A),
  accent: Color(0xFFF48FB1),
  background: Color(0xFFFCE4EC),
  textColor: Color(0xFF4A2A35),
  cardColor: Colors.white,
  fontName: 'Tajawal',
  bestFor: 'عروض شخصية وتعليمية',
);

PresentationTheme themeById(String id) {
  return presentationThemes.firstWhere(
    (t) => t.id == id,
    orElse: () => defaultTheme,
  );
}
