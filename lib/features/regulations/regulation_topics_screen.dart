import 'package:flutter/material.dart';

import '../../core/app_language.dart';
import '../../core/ads/ad_banner.dart';
import 'regulation_data.dart';
import 'regulation_lesson.dart';

class RegulationTopicsScreen extends StatefulWidget {
  const RegulationTopicsScreen({super.key, required this.category});

  final RegulationCategory category;

  @override
  State<RegulationTopicsScreen> createState() => _RegulationTopicsScreenState();
}

class _RegulationTopicsScreenState extends State<RegulationTopicsScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final amharic = AppLanguageScope.of(context).isAmharic;
    final info = _categoryInfo(widget.category, amharic);
    final lessons = regulationLessons.where((lesson) {
      if (lesson.category != widget.category) return false;
      final text =
          '${lesson.article} ${lesson.titleEn} ${lesson.titleAm} '
                  '${lesson.summaryEn} ${lesson.summaryAm}'
              .toLowerCase();
      return text.contains(query.toLowerCase().trim());
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(info.title)),
      bottomNavigationBar: const AdBanner(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F1EB),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(info.icon, size: 34, color: const Color(0xFF176B4D)),
                const SizedBox(height: 10),
                Text(info.description, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text(
                  amharic
                      ? 'ምንጭ፦ የሚኒስትሮች ምክር ቤት ደንብ ቁጥር 557/2016 ዓ.ም. (557/2024)'
                      : 'Source: Council of Ministers Regulation No. 557/2024',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: amharic ? 'ትምህርት ይፈልጉ' : 'Search lessons',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (final lesson in lessons)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF176B4D),
                    foregroundColor: Colors.white,
                    child: Text(
                      lesson.article.split('–').first,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  title: Text(
                    amharic ? lesson.titleAm : lesson.titleEn,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    amharic
                        ? 'የደንብ አንቀጽ ${lesson.article}'
                        : 'Regulation article ${lesson.article}',
                  ),
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        amharic ? lesson.summaryAm : lesson.summaryEn,
                        style: const TextStyle(fontSize: 16, height: 1.55),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (lessons.isEmpty)
            Padding(
              padding: const EdgeInsets.all(30),
              child: Center(
                child: Text(amharic ? 'ውጤት አልተገኘም' : 'No lessons found'),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            amharic
                ? 'ማስታወሻ፦ ይህ ለትምህርት የቀረበ አጭር ማጠቃለያ ነው፤ ለሕጋዊ ጉዳይ የታተመውን ሙሉ ደንብ ይመልከቱ።'
                : 'Note: These are learning summaries. Consult the published Regulation for the complete legal text.',
            style: const TextStyle(color: Colors.black54, height: 1.4),
          ),
        ],
      ),
    );
  }
}

_CategoryInfo _categoryInfo(RegulationCategory category, bool amharic) {
  return switch (category) {
    RegulationCategory.crashPrevention => _CategoryInfo(
      amharic ? 'የአደጋ መከላከል' : 'Crash prevention',
      amharic
          ? 'ፍጥነት፣ ርቀት፣ እይታ፣ ማለፍ፣ መብራትና የአሽከርካሪ ብቃት።'
          : 'Speed, distance, visibility, overtaking, lights and driver fitness.',
      Icons.health_and_safety_outlined,
    ),
    RegulationCategory.roadRules => _CategoryInfo(
      amharic ? 'የመንገድ ደንቦች' : 'Road rules',
      amharic
          ? 'ምልክቶች፣ መገናኛዎች፣ ማቆሚያ፣ ተሳፋሪና ጭነት።'
          : 'Signs, intersections, parking, passengers and loads.',
      Icons.alt_route,
    ),
    RegulationCategory.roadUsers => _CategoryInfo(
      amharic ? 'የመንገድ ተጠቃሚዎች' : 'Road users',
      amharic
          ? 'እግረኞች፣ ብስክሌቶች፣ ሞተርሳይክሎችና እንስሳት።'
          : 'Pedestrians, bicycles, motorcycles and animals.',
      Icons.directions_walk,
    ),
    RegulationCategory.emergencies => _CategoryInfo(
      amharic ? 'ከአደጋ በኋላ' : 'After a collision',
      amharic
          ? 'በአደጋ ቦታ መቆም፣ እርዳታ መስጠትና ማሳወቅ።'
          : 'Stopping at the scene, helping people and reporting the collision.',
      Icons.emergency_outlined,
    ),
    RegulationCategory.enforcement => _CategoryInfo(
      amharic ? 'ጥፋቶችና አፈጻጸም' : 'Offences and enforcement',
      amharic
          ? 'የቅጣት ነጥብ፣ ክፍያና የማሻሻያ ሥልጠና።'
          : 'Penalty points, payment and remedial training.',
      Icons.gavel_outlined,
    ),
  };
}

class _CategoryInfo {
  const _CategoryInfo(this.title, this.description, this.icon);
  final String title;
  final String description;
  final IconData icon;
}
