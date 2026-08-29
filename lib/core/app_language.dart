import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage { amharic, english }

class AppLanguageController extends ChangeNotifier {
  static const preferenceKey = 'app_language';
  AppLanguage language = AppLanguage.amharic;
  bool isLoaded = false;
  bool hasSelection = false;

  bool get isAmharic => language == AppLanguage.amharic;

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(preferenceKey);
    hasSelection = value != null;
    language = value == 'en' ? AppLanguage.english : AppLanguage.amharic;
    isLoaded = true;
    notifyListeners();
  }

  Future<void> select(AppLanguage value) async {
    language = value;
    hasSelection = true;
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      preferenceKey,
      value == AppLanguage.english ? 'en' : 'am',
    );
  }
}

class AppLanguageScope extends InheritedNotifier<AppLanguageController> {
  const AppLanguageScope({
    super.key,
    required AppLanguageController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppLanguageController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppLanguageScope>()!.notifier!;
}

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.language_rounded,
              size: 82,
              color: Color(0xFF176B4D),
            ),
            const SizedBox(height: 24),
            const Text(
              'Choose your language',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'ቋንቋዎን ይምረጡ',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 34),
            _LanguageTile(
              title: 'አማርኛ',
              subtitle: 'ትምህርቱን በአማርኛ ይመልከቱ',
              onTap: () =>
                  AppLanguageScope.of(context).select(AppLanguage.amharic),
            ),
            const SizedBox(height: 14),
            _LanguageTile(
              title: 'English',
              subtitle: 'View tutorials in English',
              onTap: () =>
                  AppLanguageScope.of(context).select(AppLanguage.english),
            ),
          ],
        ),
      ),
    ),
  );
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE3F1EB),
        child: Icon(Icons.translate, color: Color(0xFF176B4D)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
