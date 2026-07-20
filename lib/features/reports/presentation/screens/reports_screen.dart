import 'package:flutter/material.dart';
import '../../../shared/widgets/glass_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      {'icon': Icons.people, 'title': 'تقرير الطلاب', 'color': Color(0xFF00695C)},
      {'icon': Icons.how_to_reg, 'title': 'تقرير الحضور', 'color': Color(0xFFD4AF37)},
      {'icon': Icons.menu_book, 'title': 'تقرير الحفظ', 'color': Color(0xFF1565C0)},
      {'icon': Icons.sync, 'title': 'تقرير المراجعة', 'color': Color(0xFF2E7D32)},
      {'icon': Icons.star, 'title': 'تقرير التقييم', 'color': Color(0xFF7B1FA2)},
      {'icon': Icons.card_giftcard, 'title': 'تقرير النقاط', 'color': Color(0xFFE64A19)},
      {'icon': Icons.assessment, 'title': 'التقرير الشامل', 'color': Color(0xFF00796B)},
      {'icon': Icons.calendar_today, 'title': 'التقرير الدوري', 'color': Color(0xFF5D4037)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقارير'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: reports.length,
        itemBuilder: (context, index) {
          final report = reports[index];
          final color = report['color'] as Color;
          return GlassCard(
            onTap: () => _showReportOptions(context, report['title'] as String),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(report['icon'] as IconData, color: color, size: 28),
                ),
                const SizedBox(height: 16),
                Text(
                  report['title'] as String,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showReportOptions(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => GlassCard(
        borderRadius: 24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.visibility, color: Color(0xFFD4AF37)),
              title: const Text('عرض التقرير'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf, color: Color(0xFFC62828)),
              title: const Text('تصدير PDF'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.table_chart, color: Color(0xFF2E7D32)),
              title: const Text('تصدير Excel'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.share, color: Color(0xFF1565C0)),
              title: const Text('مشاركة'),
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
