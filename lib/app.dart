import 'package:flutter/material.dart';

import 'core/app_language.dart';
import 'core/ads/ad_banner.dart';
import 'core/ads/ad_service.dart';
import 'data/legacy_database.dart';
import 'features/regulations/regulation_lesson.dart';
import 'features/regulations/regulation_topics_screen.dart';
import 'features/vehicle_parts/vehicle_parts_screen.dart';

const _green = Color(0xFF176B4D);
const _ink = Color(0xFF17231E);
const _paper = Color(0xFFF6F4ED);

class DrivingTutorApp extends StatefulWidget {
  const DrivingTutorApp({super.key});

  @override
  State<DrivingTutorApp> createState() => _DrivingTutorAppState();
}

class _DrivingTutorAppState extends State<DrivingTutorApp> {
  final languageController = AppLanguageController();

  @override
  void initState() {
    super.initState();
    languageController.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: languageController,
      builder: (context, _) => AppLanguageScope(
        controller: languageController,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: languageController.isAmharic
              ? 'የመንጃ ፈቃድ አጋዥ'
              : 'Ethiopian Driving Tutor',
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
          home: languageController.isLoaded
              ? languageController.hasSelection
                    ? const HomeScreen()
                    : const LanguageSelectionScreen()
              : const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static List<_Section> _sections(bool amharic) => [
    _Section(
      amharic ? 'የፈተና ጥያቄዎች' : 'Exam questions',
      amharic ? '5,325 የመልመጃ ጥያቄዎች' : '5,325 practice questions',
      Icons.quiz_outlined,
      Color(0xFFE3F1EB),
      'quiz',
    ),
    _Section(
      amharic ? 'የትራፊክ ምልክቶች' : 'Traffic signs',
      amharic ? '95 ምልክቶች በምድብ' : '95 signs by category',
      Icons.traffic_outlined,
      Color(0xFFFFE9D6),
      'signs',
    ),
    _Section(
      amharic ? 'የአደጋ መንስኤዎች' : 'Crash prevention',
      amharic ? 'ደህንነትና ጥንቃቄ' : 'Safety and awareness',
      Icons.health_and_safety_outlined,
      Color(0xFFE8ECFA),
      'causes',
    ),
    _Section(
      amharic ? 'የመንገድ ደንቦች' : 'Road rules',
      amharic ? 'ምልክት፣ መገናኛና ማቆሚያ' : 'Signs, junctions and parking',
      Icons.alt_route,
      Color(0xFFE2F0F2),
      'road_rules',
    ),
    _Section(
      amharic ? 'የመንገድ ተጠቃሚዎች' : 'Road users',
      amharic ? 'እግረኛ፣ ብስክሌትና ሞተርሳይክል' : 'Pedestrians, cycles and motorcycles',
      Icons.directions_walk,
      Color(0xFFFFF0D5),
      'road_users',
    ),
    _Section(
      amharic ? 'ከአደጋ በኋላ' : 'After a collision',
      amharic ? 'እርዳታና ማሳወቅ' : 'Help and reporting duties',
      Icons.emergency_outlined,
      Color(0xFFFBE5DE),
      'emergencies',
    ),
    _Section(
      amharic ? 'የጥፋት እና ቅጣት' : 'Offences and penalties',
      amharic ? 'ነጥብ፣ ክፍያና ሥልጠና' : 'Points, payment and training',
      Icons.gavel_outlined,
      Color(0xFFF6E7EA),
      'penalties',
    ),
    _Section(
      amharic ? 'የመኪና ክፍሎች' : 'Vehicle parts',
      amharic ? '20 ዋና ዋና ክፍሎች' : '20 illustrated parts',
      Icons.car_repair_outlined,
      Color(0xFFE5F0F4),
      'parts',
    ),
    _Section(
      amharic ? 'የታርጋ አይነቶች' : 'Licence plates',
      amharic ? 'የኢትዮጵያ ታርጋዎች' : 'Ethiopian plate types',
      Icons.pin_outlined,
      Color(0xFFF1EAD9),
      'plates',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final language = AppLanguageScope.of(context);
    final items = _sections(language.isAmharic);
    return Scaffold(
      bottomNavigationBar: const AdBanner(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _Header(
                onInfo: () => _openInfo(context),
                onLanguage: () => _chooseLanguage(context),
              ),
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
                    section: items[index],
                    onTap: () => _open(context, items[index]),
                  ),
                  childCount: items.length,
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
      'parts' => const VehiclePartsScreen(),
      'causes' => const RegulationTopicsScreen(
        category: RegulationCategory.crashPrevention,
      ),
      'road_rules' => const RegulationTopicsScreen(
        category: RegulationCategory.roadRules,
      ),
      'road_users' => const RegulationTopicsScreen(
        category: RegulationCategory.roadUsers,
      ),
      'emergencies' => const RegulationTopicsScreen(
        category: RegulationCategory.emergencies,
      ),
      'penalties' => const RegulationTopicsScreen(
        category: RegulationCategory.enforcement,
      ),
      _ => UpdatingContentScreen(title: section.title, icon: section.icon),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  void _openInfo(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const AboutScreen()));

  Future<void> _chooseLanguage(BuildContext context) async {
    final controller = AppLanguageScope.of(context);
    final selected = await showModalBottomSheet<AppLanguage>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Language / ቋንቋ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.translate),
                title: const Text('አማርኛ'),
                onTap: () => Navigator.pop(context, AppLanguage.amharic),
              ),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('English'),
                onTap: () => Navigator.pop(context, AppLanguage.english),
              ),
            ],
          ),
        ),
      ),
    );
    if (selected != null) await controller.select(selected);
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onInfo, required this.onLanguage});
  final VoidCallback onInfo;
  final VoidCallback onLanguage;

  @override
  Widget build(BuildContext context) {
    final amharic = AppLanguageScope.of(context).isAmharic;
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
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Image.asset(
                  'assets/images/app_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: onLanguage,
                icon: const Icon(Icons.language),
                tooltip: 'Language / ቋንቋ',
              ),
              IconButton(
                onPressed: onInfo,
                icon: const Icon(Icons.info_outline),
                tooltip: amharic ? 'ስለ መተግበሪያው' : 'About',
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            amharic ? 'ሰላም!' : 'Welcome!',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            amharic
                ? 'ለመንጃ ፈቃድዎ\nበቀላሉ ይዘጋጁ'
                : 'Prepare for your\ndriving licence',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.25,
              color: _ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            amharic
                ? 'በኢትዮጵያ ለመንጃ ፈቃድ ፈተና የሚያዘጋጅዎ የትምህርት እና የመልመጃ መተግበሪያ።'
                : 'Lessons and practice designed for Ethiopian driving licence preparation.',
          ),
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
    bottomNavigationBar: const AdBanner(),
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
                        : () async {
                            if (index == questions.length - 1) {
                              await AdService.showQuizCompletionAd(() {
                                if (!context.mounted) return;
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ResultScreen(
                                      score: score,
                                      total: questions.length,
                                    ),
                                  ),
                                );
                              });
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
      bottomNavigationBar: const AdBanner(),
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
    bottomNavigationBar: const AdBanner(),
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
        Image(
          image: AssetImage('assets/images/app_logo.png'),
          width: 88,
          height: 88,
        ),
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

class _Section {
  const _Section(this.title, this.subtitle, this.icon, this.color, this.route);
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;
}
