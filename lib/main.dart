import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

void main() => runApp(const DrivingTutorApp());

const _green = Color(0xFF176B4D);
const _ink = Color(0xFF17231E);
const _paper = Color(0xFFF6F4ED);

class DrivingTutorApp extends StatelessWidget {
  const DrivingTutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'የመንጃ ፈቃድ አጋዥ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _green,
          primary: _green,
          surface: _paper,
        ),
        scaffoldBackgroundColor: _paper,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: _green,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
            side: BorderSide(color: Color(0xFFE1DED4)),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const sections = [
    _Section(
      'የፈተና ጥያቄዎች',
      '5,325 የመልመጃ ጥያቄዎች',
      Icons.quiz_outlined,
      Color(0xFFE3F1EB),
      'quiz',
    ),
    _Section(
      'የትራፊክ ምልክቶች',
      '95 ምልክቶች በምድብ',
      Icons.traffic_outlined,
      Color(0xFFFFE9D6),
      'signs',
    ),
    _Section(
      'የአደጋ መንስኤዎች',
      'ደህንነትና ጥንቃቄ',
      Icons.health_and_safety_outlined,
      Color(0xFFE8ECFA),
      'causes',
    ),
    _Section(
      'የጥፋት እና ቅጣት',
      'ወቅታዊ መረጃ ይዘጋጃል',
      Icons.gavel_outlined,
      Color(0xFFF6E7EA),
      'penalties',
    ),
    _Section(
      'የመኪና ክፍሎች',
      'ዋና ዋና ክፍሎችን ይወቁ',
      Icons.car_repair_outlined,
      Color(0xFFE5F0F4),
      'parts',
    ),
    _Section(
      'የታርጋ አይነቶች',
      'የኢትዮጵያ ታርጋዎች',
      Icons.pin_outlined,
      Color(0xFFF1EAD9),
      'plates',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _Header(onInfo: () => _openInfo(context)),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: .78,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _SectionCard(
                    section: sections[index],
                    onTap: () => _open(context, sections[index]),
                  ),
                  childCount: sections.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, _Section section) {
    final Widget page = switch (section.route) {
      'quiz' => const QuizWelcomeScreen(),
      'signs' => const SignCategoriesScreen(),
      _ => UpdatingContentScreen(title: section.title, icon: section.icon),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  void _openInfo(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const AboutScreen()));
}

class _Header extends StatelessWidget {
  const _Header({required this.onInfo});
  final VoidCallback onInfo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 14, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _green,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.directions_car_filled,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onInfo,
                icon: const Icon(Icons.info_outline),
                tooltip: 'ስለ መተግበሪያው',
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'ሰላም!',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            'ለመንጃ ፈቃድዎ\nበቀላሉ ይዘጋጁ',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.25,
              color: _ink,
            ),
          ),
          const SizedBox(height: 12),
          const Text('በኢትዮጵያ ለመንጃ ፈቃድ ፈተና የሚያዘጋጅዎ የትምህርት እና የመልመጃ መተግበሪያ።'),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.section, required this.onTap});
  final _Section section;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: section.color,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(section.icon, color: _green),
            ),
            const Spacer(),
            Text(
              section.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              section.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    ),
  );
}

class QuizWelcomeScreen extends StatefulWidget {
  const QuizWelcomeScreen({super.key});

  @override
  State<QuizWelcomeScreen> createState() => _QuizWelcomeScreenState();
}

class _QuizWelcomeScreenState extends State<QuizWelcomeScreen> {
  int count = 20;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('የፈተና ጥያቄዎች')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Icon(Icons.fact_check_outlined, size: 76, color: _green),
        const SizedBox(height: 18),
        Text(
          'የመልመጃ ፈተና',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'ጥያቄዎቹ ከነባሩ 5,325 ጥያቄዎች በዘፈቀደ ይመረጣሉ። ትክክለኛው መልስ ከመለሱ በኋላ ይታያል።',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'የጥያቄ ብዛት',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                DropdownButton<int>(
                  value: count,
                  underline: const SizedBox(),
                  items: const [10, 20, 30, 50]
                      .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                      .toList(),
                  onChanged: (value) => setState(() => count = value!),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => QuizScreen(questionCount: count)),
          ),
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Padding(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Text('ፈተናውን ጀምር'),
          ),
        ),
      ],
    ),
  );
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.questionCount});
  final int questionCount;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<List<Question>> _questions;
  int index = 0;
  int score = 0;
  int? selected;

  @override
  void initState() {
    super.initState();
    _questions = LegacyDatabase.questions(widget.questionCount);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('የመልመጃ ፈተና')),
    body: FutureBuilder<List<Question>>(
      future: _questions,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ErrorState(message: snapshot.error.toString());
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final questions = snapshot.data!;
        final q = questions[index];
        return Column(
          children: [
            LinearProgressIndicator(
              value: (index + 1) / questions.length,
              minHeight: 5,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'ጥያቄ ${index + 1} / ${questions.length}',
                    style: const TextStyle(
                      color: _green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    q.text,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 22),
                  for (var i = 0; i < q.answers.length; i++)
                    _AnswerTile(
                      text: q.answers[i],
                      selected: selected == i,
                      correct: q.correct == i,
                      revealed: selected != null,
                      onTap: selected == null
                          ? () => setState(() {
                              selected = i;
                              if (i == q.correct) score++;
                            })
                          : null,
                    ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: selected == null
                        ? null
                        : () {
                            if (index == questions.length - 1) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ResultScreen(
                                    score: score,
                                    total: questions.length,
                                  ),
                                ),
                              );
                            } else {
                              setState(() {
                                index++;
                                selected = null;
                              });
                            }
                          },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Text(
                        index == questions.length - 1 ? 'ውጤት አሳይ' : 'ቀጣይ',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.text,
    required this.selected,
    required this.correct,
    required this.revealed,
    required this.onTap,
  });
  final String text;
  final bool selected;
  final bool correct;
  final bool revealed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final showCorrect = revealed && correct;
    final showWrong = revealed && selected && !correct;
    final color = showCorrect
        ? Colors.green
        : showWrong
        ? Colors.red
        : selected
        ? _green
        : const Color(0xFFE1DED4);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: showCorrect
            ? Colors.green.withValues(alpha: .08)
            : showWrong
            ? Colors.red.withValues(alpha: .07)
            : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: color,
            width: selected || showCorrect ? 2 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  showCorrect
                      ? Icons.check_circle
                      : showWrong
                      ? Icons.cancel
                      : Icons.circle_outlined,
                  color: color,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(fontSize: 16, height: 1.4),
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

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.score, required this.total});
  final int score;
  final int total;

  @override
  Widget build(BuildContext context) {
    final percent = (score * 100 / total).round();
    final passed = percent >= 74;
    return Scaffold(
      appBar: AppBar(title: const Text('ውጤት')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              passed ? Icons.emoji_events_outlined : Icons.school_outlined,
              size: 92,
              color: passed ? const Color(0xFFD49B18) : _green,
            ),
            const SizedBox(height: 20),
            Text(
              passed ? 'አልፈዋል!' : 'ተጨማሪ ልምምድ ያድርጉ',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            Text(
              '$score / $total  ($percent%)',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: _green,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('እንደገና ሞክር'),
                ),
              ),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text('ወደ መነሻ ተመለስ'),
            ),
          ],
        ),
      ),
    );
  }
}

class SignCategoriesScreen extends StatelessWidget {
  const SignCategoriesScreen({super.key});
  static const categories = [
    ('f', 'ቅድሚያ ምልክቶች', Icons.alt_route),
    ('i', 'መረጃ ሰጪ ምልክቶች', Icons.info_outline),
    ('m', 'አስገዳጅ ምልክቶች', Icons.directions_car),
    ('w', 'ማስጠንቀቂያ ምልክቶች', Icons.warning_amber_rounded),
    ('l', 'የትራፊክ መብራት', Icons.traffic),
    ('p', 'ክልከላ ምልክቶች', Icons.block),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('የትራፊክ ምልክቶች')),
    body: ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: categories.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final item = categories[i];
        return Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 9,
            ),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFE3F1EB),
              child: Icon(item.$3, color: _green),
            ),
            title: Text(
              item.$2,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SignsScreen(type: item.$1, title: item.$2),
              ),
            ),
          ),
        );
      },
    ),
  );
}

class SignsScreen extends StatelessWidget {
  const SignsScreen({super.key, required this.type, required this.title});
  final String type;
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: FutureBuilder<List<TrafficSign>>(
      future: LegacyDatabase.signs(type),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ErrorState(message: snapshot.error.toString());
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.data!.isEmpty) {
          return const Center(child: Text('በዚህ ምድብ ምልክት አልተገኘም።'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: snapshot.data!.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final sign = snapshot.data![i];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/${sign.image}.png',
                      width: 76,
                      height: 76,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const SizedBox(
                        width: 76,
                        height: 76,
                        child: Icon(Icons.traffic, size: 42, color: _green),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        sign.description,
                        style: const TextStyle(height: 1.45),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ),
  );
}

class UpdatingContentScreen extends StatelessWidget {
  const UpdatingContentScreen({
    super.key,
    required this.title,
    required this.icon,
  });
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 72, color: _green),
            const SizedBox(height: 20),
            Text(
              'ይህ ክፍል እየተሻሻለ ነው',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'የቀድሞውን መረጃ እንዳንደግም እና አሁን ካለው የኢትዮጵያ ሕግና ደንብ ጋር እንዲጣጣም ይዘቱ ከታመነ ምንጭ እየተከለሰ ነው።',
              textAlign: TextAlign.center,
              style: TextStyle(height: 1.55),
            ),
          ],
        ),
      ),
    ),
  );
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('ስለ መተግበሪያው')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: const [
        Icon(Icons.directions_car_filled, size: 76, color: _green),
        SizedBox(height: 18),
        Text(
          'የመንጃ ፈቃድ አጋዥ',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 18),
        Text(
          'ይህ አዲሱ Flutter ስሪት ነው። መተግበሪያው የኢትዮጵያ አሽከርካሪዎችን ለፈተና ለማዘጋጀት የጥያቄ ልምምድ፣ የትራፊክ ምልክቶች እና የደህንነት ትምህርቶችን ያቀርባል።',
          textAlign: TextAlign.center,
          style: TextStyle(height: 1.6),
        ),
      ],
    ),
  );
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 52, color: Colors.red),
          const SizedBox(height: 12),
          const Text('መረጃውን መክፈት አልተቻለም።'),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    ),
  );
}

class LegacyDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    final docs = await getApplicationDocumentsDirectory();
    final target = p.join(docs.path, 'driving_content_v1.db');
    if (!await File(target).exists()) {
      final data = await rootBundle.load('assets/data/full.hrm');
      await File(target).writeAsBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        flush: true,
      );
    }
    _database = await openDatabase(target, readOnly: true);
    return _database!;
  }

  static Future<List<Question>> questions(int count) async {
    final db = await database;
    final rows = await db.query(
      'que',
      columns: ['id', 'question', 'a', 'b', 'c', 'd'],
      orderBy: 'RANDOM()',
      limit: count,
    );
    return rows.map(Question.fromRow).toList();
  }

  static Future<List<TrafficSign>> signs(String type) async {
    final db = await database;
    final rows = await db.query(
      'sign',
      columns: ['image', 'description'],
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'id',
    );
    return rows.map(TrafficSign.fromRow).toList();
  }
}

class Question {
  Question({required this.text, required this.answers, required this.correct});
  final String text;
  final List<String> answers;
  final int correct;

  factory Question.fromRow(Map<String, Object?> row) {
    final raw = ['a', 'b', 'c', 'd']
        .map((key) => (row[key] as String? ?? '').trim())
        .where((answer) => answer.isNotEmpty)
        .toList();
    var correct = raw.indexWhere((answer) => answer.startsWith('***'));
    if (correct < 0) correct = 0;
    final clean = raw
        .map((answer) => answer.replaceFirst('***', '').trim())
        .toList();
    final order = List.generate(clean.length, (i) => i)..shuffle(Random());
    return Question(
      text: row['question'] as String? ?? '',
      answers: order.map((i) => clean[i]).toList(),
      correct: order.indexOf(correct),
    );
  }
}

class TrafficSign {
  const TrafficSign(this.image, this.description);
  final String image;
  final String description;
  factory TrafficSign.fromRow(Map<String, Object?> row) => TrafficSign(
    row['image'] as String? ?? '',
    row['description'] as String? ?? '',
  );
}

class _Section {
  const _Section(this.title, this.subtitle, this.icon, this.color, this.route);
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;
}
