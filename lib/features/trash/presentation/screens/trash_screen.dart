import 'package:flutter/material.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/floating_back_button.dart';

class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deletedItems = [
      {'name': 'أحمد محمد', 'type': 'طالب', 'date': '2026/07/18', 'daysLeft': 28},
      {'name': 'حلقة الفجر', 'type': 'حلقة', 'date': '2026/07/17', 'daysLeft': 27},
      {'name': 'جلسة 15/07', 'type': 'جلسة', 'date': '2026/07/15', 'daysLeft': 25},
      {'name': 'تقرير يونيو', 'type': 'تقرير', 'date': '2026/07/10', 'daysLeft': 20},
      {'name': 'خالد العلي', 'type': 'طالب', 'date': '2026/07/08', 'daysLeft': 18},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('سلة المحذوفات'),
        actions: [
          TextButton.icon(
            onPressed: () => _showEmptyTrashDialog(context),
            icon: const Icon(Icons.delete_forever, color: Colors.red, size: 20),
            label: const Text('إفراغ', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: deletedItems.length,
            itemBuilder: (context, index) {
              final item = deletedItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GlassCard(
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.restore_from_trash, color: Colors.red),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['name']!,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${item['type']} | محذوف: ${item['date']}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              'يتبقى ${item['daysLeft']} يوم',
                              style: TextStyle(
                                color: Colors.orange.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.restore, color: Color(0xFF009688)),
                            onPressed: () => _showRestoreDialog(context, item['name']!),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_forever, color: Colors.red),
                            onPressed: () => _showPermanentDeleteDialog(context, item['name']!),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const FloatingBackButton(),
        ],
      ),
    );
  }

  void _showRestoreDialog(BuildContext context, String itemName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('استعادة'),
        content: Text('هل تريد استعادة "$itemName"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✓ تمت الاستعادة بنجاح')),
              );
            },
            child: const Text('استعادة'),
          ),
        ],
      ),
    );
  }

  void _showPermanentDeleteDialog(BuildContext context, String itemName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف نهائي', style: TextStyle(color: Colors.red)),
        content: Text('هل أنت متأكد من حذف "$itemName" نهائياً؟ لا يمكن التراجع عن هذا الإجراء.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✓ تم الحذف النهائي')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('حذف نهائي'),
          ),
        ],
      ),
    );
  }

  void _showEmptyTrashDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إفراغ السلة', style: TextStyle(color: Colors.red)),
        content: const Text('هل أنت متأكد من إفراغ سلة المحذوفات؟ سيتم حذف جميع العناصر نهائياً.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✓ تم إفراغ السلة')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('إفراغ'),
          ),
        ],
      ),
    );
  }
}
