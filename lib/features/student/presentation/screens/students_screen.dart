import 'package:flutter/material.dart';
import '../../../shared/widgets/glass_card.dart';

class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final students = [
      {'name': 'أحمد محمد', 'circle': 'حلقة الفجر', 'level': 'متوسط', 'surah': 'البقرة'},
      {'name': 'خالد العلي', 'circle': 'حلقة الفجر', 'level': 'متقدم', 'surah': 'آل عمران'},
      {'name': 'محمد عبدالله', 'circle': 'حلقة المغرب', 'level': 'مبتدئ', 'surah': 'الفاتحة'},
      {'name': 'عمر فاروق', 'circle': 'حلقة العصر', 'level': 'متوسط', 'surah': 'النساء'},
      {'name': 'علي بن أبي طالب', 'circle': 'حلقة الفجر', 'level': 'متقدم', 'surah': 'المائدة'},
      {'name': 'فاطمة الزهراء', 'circle': 'حلقة المغرب', 'level': 'متوسط', 'surah': 'الأنعام'},
      {'name': 'عائشة بنت أبي بكر', 'circle': 'حلقة الظهر', 'level': 'متقدم', 'surah': 'الأعراف'},
      {'name': 'خديجة بنت خويلد', 'circle': 'حلقة الفجر', 'level': 'مبتدئ', 'surah': 'الفاتحة'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الطلاب'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              child: Row(
                children: [
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFD4AF37).withOpacity(0.8),
                          const Color(0xFFB8960C),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(
                        student['name']!.substring(0, 2),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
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
                          student['name']!,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${student['circle']} | ${student['level']}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          'سورة ${student['surah']}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFFD4AF37),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
