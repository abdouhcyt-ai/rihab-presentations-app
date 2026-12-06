// شاشة دورة PowerPoint: الفصول والدروس مع تتبّع التقدّم.
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../course_data.dart';
import '../ui_kit.dart';

const String _doneLessonsKey = 'rihab_done_lessons';

Future<Set<String>> loadDoneLessons() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList(_doneLessonsKey)?.toSet() ?? {};
}

Future<void> toggleLessonDone(String lessonId, bool done) async {
  final prefs = await SharedPreferences.getInstance();
  final set = prefs.getStringList(_doneLessonsKey)?.toSet() ?? <String>{};
  if (done) {
    set.add(lessonId);
  } else {
    set.remove(lessonId);
  }
  await prefs.setStringList(_doneLessonsKey, set.toList());
}

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  Set<String> _done = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final done = await loadDoneLessons();
    if (mounted) setState(() => _done = done);
  }

  @override
  Widget build(BuildContext context) {
    final total = totalLessons;
    final doneCount = _done.length;
    final progress = total == 0 ? 0.0 : doneCount / total;
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: const Text('📚 دورة PowerPoint من الصفر'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: RihabColors.textDark,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: RihabColors.pinkGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أنهيتِ $doneCount من $total درساً 🎀',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: Colors.white.withValues(alpha: 0.3),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFFFD54F),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  progress >= 1
                      ? 'مبروك! أكملتِ الدورة كاملة 🌸👏'
                      : 'تابعي درساً كل يوم وستصبحين محترفة قريباً ✨',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...powerPointCourse.map((chapter) {
            final chapterDone = chapter.lessons
                .where((l) => _done.contains(l.id))
                .length;
            return _ChapterCard(
              chapter: chapter,
              doneCount: chapterDone,
              doneLessons: _done,
              onLessonChanged: _load,
            );
          }),
        ],
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  final Chapter chapter;
  final int doneCount;
  final Set<String> doneLessons;
  final VoidCallback onLessonChanged;

  const _ChapterCard({
    required this.chapter,
    required this.doneCount,
    required this.doneLessons,
    required this.onLessonChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: Colors.white,
      elevation: 2,
      shadowColor: RihabColors.pink.withValues(alpha: 0.12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: RihabColors.pinkBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                chapter.emoji,
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          title: Text(
            chapter.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: RihabColors.textDark,
            ),
          ),
          subtitle: Text(
            '${chapter.goal}\n$doneCount/${chapter.lessons.length} دروس',
            style: const TextStyle(
              fontSize: 12,
              color: RihabColors.textMuted,
              height: 1.5,
            ),
          ),
          children: chapter.lessons.map((lesson) {
            final isDone = doneLessons.contains(lesson.id);
            return ListTile(
              leading: Icon(
                isDone ? Icons.check_circle : Icons.play_circle_outline,
                color: isDone ? Colors.green : RihabColors.pink,
              ),
              title: Text(
                '${lesson.emoji} ${lesson.title}',
                style: TextStyle(
                  color: RihabColors.textDark,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              trailing: const Icon(
                Icons.chevron_left,
                color: RihabColors.textMuted,
              ),
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LessonDetailScreen(lesson: lesson),
                  ),
                );
                onLessonChanged();
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class LessonDetailScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  bool _done = false;

  @override
  void initState() {
    super.initState();
    loadDoneLessons().then((done) {
      if (mounted) setState(() => _done = done.contains(widget.lesson.id));
    });
  }

  Future<void> _toggleDone() async {
    final next = !_done;
    await toggleLessonDone(widget.lesson.id, next);
    if (mounted) setState(() => _done = next);
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    return Scaffold(
      backgroundColor: RihabColors.background,
      appBar: AppBar(
        title: Text('${lesson.emoji} ${lesson.title}'),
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
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF0D6DE)),
            ),
            child: Text(
              lesson.explanation,
              style: const TextStyle(
                fontSize: 16,
                height: 1.8,
                color: RihabColors.textDark,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: '📌 النقاط الأساسية'),
          const SizedBox(height: 10),
          ...lesson.keyPoints.map(
            (p) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: RihabColors.lavenderBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🌸 ', style: TextStyle(fontSize: 14)),
                  Expanded(
                    child: Text(
                      p,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: RihabColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFF3E0), Color(0xFFFCE4EC)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: RihabColors.gold.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '✍️ تمرين عملي',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: RihabColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  lesson.exercise,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: RihabColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              label: _done ? '✓ أنهيتِ هذا الدرس' : 'أنهيت هذا الدرس 🌸',
              icon: _done ? Icons.check : Icons.done,
              onPressed: _toggleDone,
            ),
          ),
        ],
      ),
    );
  }
}
