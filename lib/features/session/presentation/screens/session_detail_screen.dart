import 'package:flutter/material.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/floating_back_button.dart';
import '../../../core/utils/quran_data.dart';

class SessionDetailScreen extends StatefulWidget {
  final int sessionId;

  const SessionDetailScreen({super.key, required this.sessionId});

  @override
  State<SessionDetailScreen> createState() => _SessionDetailScreenState();
}

class _SessionDetailScreenState extends State<SessionDetailScreen> {
  int _currentStudentIndex = 0;

  final List<Map<String, dynamic>> _students = [
    {
      'id': 1,
      'name': 'أحمد محمد',
      'avatar': 'أح',
      'surah': 2,
      'ayah': 120,
      'status': 'completed',
      'attendance': true,
      'memorizedFrom': 120,
      'memorizedTo': 125,
      'revisionSurah': 1,
      'revisionFrom': 1,
      'revisionTo': 7,
      'behavior': 5,
      'participation': 4,
      'tajweed': 5,
      'recitation': 4,
      'points': 15,
      'notes': '',
    },
    {
      'id': 2,
      'name': 'خالد العلي',
      'avatar': 'خ',
      'surah': 3,
      'ayah': 45,
      'status': 'pending',
      'attendance': true,
      'memorizedFrom': 0,
      'memorizedTo': 0,
      'revisionSurah': 2,
      'revisionFrom': 100,
      'revisionTo': 110,
      'behavior': 0,
      'participation': 0,
      'tajweed': 0,
      'recitation': 0,
      'points': 0,
      'notes': '',
    },
    {
      'id': 3,
      'name': 'محمد عبدالله',
      'avatar': 'م',
      'surah': 4,
      'ayah': 89,
      'status': 'pending',
      'attendance': true,
      'memorizedFrom': 0,
      'memorizedTo': 0,
      'revisionSurah': 3,
      'revisionFrom': 30,
      'revisionTo': 40,
      'behavior': 0,
      'participation': 0,
      'tajweed': 0,
      'recitation': 0,
      'points': 0,
      'notes': '',
    },
    {
      'id': 4,
      'name': 'عمر فاروق',
      'avatar': 'ع',
      'surah': 5,
      'ayah': 32,
      'status': 'pending',
      'attendance': false,
      'memorizedFrom': 0,
      'memorizedTo': 0,
      'revisionSurah': 4,
      'revisionFrom': 1,
      'revisionTo': 20,
      'behavior': 0,
      'participation': 0,
      'tajweed': 0,
      'recitation': 0,
      'points': 0,
      'notes': 'غائب بعذر',
    },
    {
      'id': 5,
      'name': 'علي بن أبي طالب',
      'avatar': 'عل',
      'surah': 6,
      'ayah': 15,
      'status': 'pending',
      'attendance': true,
      'memorizedFrom': 0,
      'memorizedTo': 0,
      'revisionSurah': 5,
      'revisionFrom': 1,
      'revisionTo': 15,
      'behavior': 0,
      'participation': 0,
      'tajweed': 0,
      'recitation': 0,
      'points': 0,
      'notes': '',
    },
  ];

  void _showStudentBottomSheet(BuildContext context, Map<String, dynamic> student, int index) {
    _currentStudentIndex = index;

    // Calculate smart suggestions
    final surahName = QuranData.getSurahName(student['surah'] as int);
    final ayahCount = QuranData.getAyahCount(student['surah'] as int);
    final suggestedEnd = (student['ayah'] as int) + 5;
    final actualEnd = suggestedEnd > ayahCount ? ayahCount : suggestedEnd;
    final isSurahComplete = actualEnd == ayahCount;
    final nextSurah = isSurahComplete ? (student['surah'] as int) + 1 : null;
    final nextSurahName = nextSurah != null ? QuranData.getSurahName(nextSurah) : null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          return DraggableScrollableSheet(
            initialChildSize: 0.88,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return GlassCard(
                borderRadius: 32,
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Handle
                      Center(
                        child: Container(
                          width: 40, height: 4,
                          margin: const EdgeInsets.only(top: 12, bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),

                      // Student Header
                      _buildStudentHeader(student),

                      const Divider(height: 32),

                      // Tabs
                      _buildTabs(setSheetState),

                      const SizedBox(height: 20),

                      // Attendance Section
                      _buildAttendanceSection(student, setSheetState),

                      const SizedBox(height: 20),

                      // Memorization Section with Smart Suggestions
                      _buildMemorizationSection(
                        student, 
                        surahName, 
                        ayahCount, 
                        actualEnd, 
                        isSurahComplete, 
                        nextSurahName,
                        setSheetState,
                      ),

                      const SizedBox(height: 20),

                      // Revision Section
                      _buildRevisionSection(student, setSheetState),

                      const SizedBox(height: 20),

                      // Evaluation Section
                      _buildEvaluationSection(student, setSheetState),

                      const SizedBox(height: 20),

                      // Points & Notes
                      _buildPointsAndNotes(student, setSheetState),

                      const SizedBox(height: 24),

                      // Action Buttons
                      _buildActionButtons(context, index),

                      const SizedBox(height: 32),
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

  Widget _buildStudentHeader(Map<String, dynamic> student) {
    return Row(
      children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFD4AF37), Color(0xFFB8960C)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Center(
            child: Text(
              student['avatar'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                student['name'],
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'سورة ${QuranData.getSurahName(student['surah'])} - الآية ${student['ayah']}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }

  int _activeTab = 0;

  Widget _buildTabs(StateSetter setSheetState) {
    final tabs = [
      {'icon': Icons.how_to_reg, 'label': 'الحضور'},
      {'icon': Icons.menu_book, 'label': 'الحفظ'},
      {'icon': Icons.sync, 'label': 'المراجعة'},
      {'icon': Icons.star, 'label': 'التقييم'},
      {'icon': Icons.card_giftcard, 'label': 'النقاط'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tabs.asMap().entries.map((entry) {
          final isActive = entry.key == _activeTab;
          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: InkWell(
              onTap: () => setSheetState(() => _activeTab = entry.key),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFFD4AF37).withOpacity(0.15)
                      : Colors.white.withOpacity(0.03),
                  borderRadius: BorderRadius.circular(12),
                  border: isActive
                      ? Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3))
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      entry.value['icon'] as IconData,
                      color: isActive ? const Color(0xFFD4AF37) : Colors.grey,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      entry.value['label'] as String,
                      style: TextStyle(
                        color: isActive ? const Color(0xFFD4AF37) : Colors.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAttendanceSection(Map<String, dynamic> student, StateSetter setSheetState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'حالة الحضور',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setSheetState(() => student['attendance'] = true),
                icon: const Icon(Icons.check, size: 18),
                label: const Text('حاضر'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: student['attendance'] == true
                      ? const Color(0xFF009688)
                      : const Color(0xFF009688).withOpacity(0.3),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setSheetState(() => student['attendance'] = false),
                icon: const Icon(Icons.close, size: 18),
                label: const Text('غائب'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: student['attendance'] == false
                      ? const Color(0xFFC62828)
                      : const Color(0xFFC62828).withOpacity(0.3),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'ملاحظات الحضور',
            hintText: 'أضف ملاحظة...',
          ),
        ),
      ],
    );
  }

  Widget _buildMemorizationSection(
    Map<String, dynamic> student,
    String surahName,
    int ayahCount,
    int actualEnd,
    bool isSurahComplete,
    String? nextSurahName,
    StateSetter setSheetState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'الحفظ',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'مقترح: $surahName ${student['ayah']}-$actualEnd',
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Smart suggestion for next surah
        if (isSurahComplete && nextSurahName != null)
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF00695C).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF00695C).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: Color(0xFF009688), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'اكتملت السورة! اقتراح: البدء في سورة $nextSurahName',
                    style: const TextStyle(
                      color: Color(0xFF009688),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setSheetState(() {
                      student['surah'] = (student['surah'] as int) + 1;
                      student['ayah'] = 1;
                    });
                  },
                  child: const Text('قبول', style: TextStyle(color: Color(0xFF009688))),
                ),
              ],
            ),
          ),

        Row(
          children: [
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<int>(
                value: student['surah'],
                decoration: const InputDecoration(labelText: 'السورة'),
                items: List.generate(114, (i) => i + 1).map((num) {
                  return DropdownMenuItem(
                    value: num,
                    child: Text('${QuranData.getSurahName(num)} ($num)'),
                  );
                }).toList(),
                onChanged: (value) => setSheetState(() => student['surah'] = value),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: student['ayah'].toString(),
                decoration: InputDecoration(
                  labelText: 'من آية',
                  helperText: 'من $ayahCount',
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  final ayah = int.tryParse(value) ?? 0;
                  if (ayah > ayahCount) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('عدد آيات السورة $ayahCount فقط'),
                        backgroundColor: Theme.of(context).colorScheme.error,
                      ),
                    );
                  }
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: actualEnd.toString(),
                decoration: const InputDecoration(labelText: 'إلى آية'),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Quality Selector
        Text(
          'جودة الحفظ',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _QualityChip(label: 'ممتاز', color: const Color(0xFF2E7D32), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'جيد', color: const Color(0xFF1565C0), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'متوسط', color: const Color(0xFFF9A825), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'يحتاج', color: const Color(0xFFEF6C00), onTap: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildRevisionSection(Map<String, dynamic> student, StateSetter setSheetState) {
    final revisionSurahName = QuranData.getSurahName(student['revisionSurah']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'المراجعة',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF00695C).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'آخر مراجعة: $revisionSurahName ${student['revisionFrom']}-${student['revisionTo']}',
                style: const TextStyle(
                  color: Color(0xFF00695C),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<int>(
                value: student['revisionSurah'],
                decoration: const InputDecoration(labelText: 'سورة المراجعة'),
                items: List.generate(114, (i) => i + 1).map((num) {
                  return DropdownMenuItem(
                    value: num,
                    child: Text(QuranData.getSurahName(num)),
                  );
                }).toList(),
                onChanged: (value) => setSheetState(() => student['revisionSurah'] = value),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: student['revisionFrom'].toString(),
                decoration: const InputDecoration(labelText: 'من آية'),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                initialValue: student['revisionTo'].toString(),
                decoration: const InputDecoration(labelText: 'إلى آية'),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _QualityChip(label: 'ممتاز', color: const Color(0xFF2E7D32), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'جيد', color: const Color(0xFF1565C0), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'متوسط', color: const Color(0xFFF9A825), onTap: () {}),
            const SizedBox(width: 8),
            _QualityChip(label: 'يحتاج', color: const Color(0xFFEF6C00), onTap: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildEvaluationSection(Map<String, dynamic> student, StateSetter setSheetState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التقييم',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        _ScoreSlider(
          label: 'السلوك',
          value: (student['behavior'] as int).toDouble(),
          onChanged: (v) => setSheetState(() => student['behavior'] = v.round()),
        ),
        _ScoreSlider(
          label: 'المشاركة',
          value: (student['participation'] as int).toDouble(),
          onChanged: (v) => setSheetState(() => student['participation'] = v.round()),
        ),
        _ScoreSlider(
          label: 'التجويد',
          value: (student['tajweed'] as int).toDouble(),
          onChanged: (v) => setSheetState(() => student['tajweed'] = v.round()),
        ),
        _ScoreSlider(
          label: 'التلاوة',
          value: (student['recitation'] as int).toDouble(),
          onChanged: (v) => setSheetState(() => student['recitation'] = v.round()),
        ),
      ],
    );
  }

  Widget _buildPointsAndNotes(Map<String, dynamic> student, StateSetter setSheetState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'النقاط والملاحظات',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFD4AF37), size: 28),
                    const SizedBox(height: 8),
                    Text(
                      '${student['points']}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFD4AF37),
                      ),
                    ),
                    Text('نقطة', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.card_giftcard, color: Color(0xFF009688), size: 28),
                    const SizedBox(height: 8),
                    Text(
                      '${(student['points'] as int) ~/ 10}',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF009688),
                      ),
                    ),
                    Text('جائزة', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextFormField(
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'ملاحظات',
            hintText: 'أضف ملاحظات عن الطالب...',
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context, int index) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: index > 0 ? () {
              Navigator.pop(context);
              Future.delayed(const Duration(milliseconds: 300), () {
                _showStudentBottomSheet(context, _students[index - 1], index - 1);
              });
            } : null,
            icon: const Icon(Icons.arrow_forward, size: 18),
            label: const Text('السابق'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            onPressed: () {
              setState(() => _students[index]['status'] = 'completed');
              Navigator.pop(context);
              _showSuccessSnackBar(context);
            },
            icon: const Icon(Icons.save, size: 18),
            label: const Text('حفظ'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: index < _students.length - 1 ? () {
              Navigator.pop(context);
              Future.delayed(const Duration(milliseconds: 300), () {
                _showStudentBottomSheet(context, _students[index + 1], index + 1);
              });
            } : null,
            icon: const Icon(Icons.arrow_back, size: 18),
            label: const Text('التالي'),
          ),
        ),
      ],
    );
  }

  void _showSuccessSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            const Text('✔ تم التسجيل بنجاح'),
          ],
        ),
        backgroundColor: const Color(0xFF00695C),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final completedCount = _students.where((s) => s['status'] == 'completed').length;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF0D1117), const Color(0xFF161B22)]
                    : [const Color(0xFFFAF7F0), const Color(0xFFF5F0E1)],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Session Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'حلقة التحفيظ - الفجر',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '٥:٠٠ ص - ٦:٣٠ ص | مسجد النور',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF009688).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'نشطة',
                                style: TextStyle(
                                  color: Color(0xFF009688),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: completedCount / _students.length,
                          backgroundColor: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.black.withOpacity(0.05),
                          valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                          borderRadius: BorderRadius.circular(4),
                          minHeight: 6,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$completedCount / ${_students.length} طلاب تم تسجيلهم',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),

                // Students List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _students.length,
                    itemBuilder: (context, index) {
                      final student = _students[index];
                      final isCompleted = student['status'] == 'completed';
                      final isAbsent = student['attendance'] == false;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GlassCard(
                          onTap: () => _showStudentBottomSheet(context, student, index),
                          child: Row(
                            children: [
                              Container(
                                width: 48, height: 48,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: isCompleted
                                        ? [const Color(0xFF009688), const Color(0xFF00695C)]
                                        : isAbsent
                                            ? [const Color(0xFF757575), const Color(0xFF616161)]
                                            : [const Color(0xFFD4AF37), const Color(0xFFB8960C)],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Text(
                                    student['avatar'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student['name'],
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (isCompleted)
                                      Text(
                                        '✓ تم التسجيل',
                                        style: TextStyle(
                                          color: const Color(0xFF009688),
                                          fontSize: 12,
                                        ),
                                      )
                                    else if (isAbsent)
                                      Text(
                                        'غائب',
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      )
                                    else
                                      Text(
                                        'انقر للتسجيل',
                                        style: TextStyle(
                                          color: const Color(0xFFD4AF37),
                                          fontSize: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 32, height: 32,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? const Color(0xFF009688).withOpacity(0.2)
                                      : isAbsent
                                          ? Colors.grey.withOpacity(0.1)
                                          : Colors.white.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  isCompleted
                                      ? Icons.check
                                      : isAbsent
                                          ? Icons.close
                                          : Icons.circle_outlined,
                                  color: isCompleted
                                      ? const Color(0xFF009688)
                                      : isAbsent
                                          ? Colors.grey
                                          : Colors.grey,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const FloatingBackButton(),
        ],
      ),
    );
  }
}

class _QualityChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QualityChip({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _ScoreSlider extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  const _ScoreSlider({required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFD4AF37).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${value.round()}',
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 5,
          divisions: 5,
          onChanged: onChanged,
          activeColor: const Color(0xFFD4AF37),
          inactiveColor: Colors.grey.withOpacity(0.2),
        ),
      ],
    );
  }
}
