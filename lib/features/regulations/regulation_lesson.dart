enum RegulationCategory {
  crashPrevention,
  roadRules,
  roadUsers,
  emergencies,
  enforcement,
}

class RegulationLesson {
  const RegulationLesson({
    required this.article,
    required this.category,
    required this.titleEn,
    required this.titleAm,
    required this.summaryEn,
    required this.summaryAm,
  });

  final String article;
  final RegulationCategory category;
  final String titleEn;
  final String titleAm;
  final String summaryEn;
  final String summaryAm;
}
