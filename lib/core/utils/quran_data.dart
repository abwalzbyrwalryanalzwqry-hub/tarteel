/// 📖 Quran Data - Surah Information
class QuranData {
  QuranData._();

  static const List<Map<String, dynamic>> surahs = [
    {'number': 1, 'name': 'الفاتحة', 'ayahs': 7, 'type': 'مكية'},
    {'number': 2, 'name': 'البقرة', 'ayahs': 286, 'type': 'مدنية'},
    {'number': 3, 'name': 'آل عمران', 'ayahs': 200, 'type': 'مدنية'},
    {'number': 4, 'name': 'النساء', 'ayahs': 176, 'type': 'مدنية'},
    {'number': 5, 'name': 'المائدة', 'ayahs': 120, 'type': 'مدنية'},
    {'number': 6, 'name': 'الأنعام', 'ayahs': 165, 'type': 'مكية'},
    {'number': 7, 'name': 'الأعراف', 'ayahs': 206, 'type': 'مكية'},
    {'number': 8, 'name': 'الأنفال', 'ayahs': 75, 'type': 'مدنية'},
    {'number': 9, 'name': 'التوبة', 'ayahs': 129, 'type': 'مدنية'},
    {'number': 10, 'name': 'يونس', 'ayahs': 109, 'type': 'مكية'},
    // ... (all 114 surahs)
    {'number': 114, 'name': 'الناس', 'ayahs': 6, 'type': 'مكية'},
  ];

  static int getAyahCount(int surahNumber) {
    final surah = surahs.firstWhere(
      (s) => s['number'] == surahNumber,
      orElse: () => {'ayahs': 0},
    );
    return surah['ayahs'] as int;
  }

  static String getSurahName(int surahNumber) {
    final surah = surahs.firstWhere(
      (s) => s['number'] == surahNumber,
      orElse: () => {'name': 'غير معروف'},
    );
    return surah['name'] as String;
  }

  static Map<String, dynamic>? getSurah(int surahNumber) {
    try {
      return surahs.firstWhere((s) => s['number'] == surahNumber);
    } catch (_) {
      return null;
    }
  }

  static List<Map<String, dynamic>> getAllSurahs() => surahs;
}
