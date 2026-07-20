import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/glass_card.dart';

class SessionScreen extends StatelessWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sessions = [
      {'id': 1, 'title': 'حلقة التحفيظ - الفجر', 'time': '٥:٠٠ ص', 'location': 'مسجد النور', 'status': 'active'},
      {'id': 2, 'title': 'حلقة التجويد - المغرب', 'time': '٧:٣٠ م', 'location': 'مركز الفرقان', 'status': 'upcoming'},
      {'id': 3, 'title': 'حلقة المراجعة - العصر', 'time': '٤:٠٠ م', 'location': 'مسجد الرحمة', 'status': 'completed'},
      {'id': 4, 'title': 'حلقة التفسير - الفجر', 'time': '٥:٠٠ ص', 'location': 'مسجد الإيمان', 'status': 'active'},
      {'id': 5, 'title': 'حلقة النورانية - الظهر', 'time': '١٢:٠٠ م', 'location': 'مركز الهدى', 'status': 'upcoming'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الجلسات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showCreateSessionDialog(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sessions.length,
        itemBuilder: (context, index) {
          final session = sessions[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              onTap: () => context.push('/sessions/${session['id']}'),
              child: Row(
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _getStatusColors(session['status'] as String),
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.menu_book, color: Colors.white),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(session['title'] as String,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            )),
                        const SizedBox(height: 4),
                        Text('🕐 ${session['time']} | 📍 ${session['location']}',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_back_ios, size: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<Color> _getStatusColors(String status) {
    switch (status) {
      case 'active':
        return [const Color(0xFF009688), const Color(0xFF00695C)];
      case 'upcoming':
        return [const Color(0xFFD4AF37), const Color(0xFFB8960C)];
      case 'completed':
        return [const Color(0xFF2E7D32), const Color(0xFF1B5E20)];
      default:
        return [const Color(0xFF757575), const Color(0xFF616161)];
    }
  }

  void _showCreateSessionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('جلسة جديدة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'اسم الجلسة'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              decoration: const InputDecoration(labelText: 'الوقت'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إنشاء'),
          ),
        ],
      ),
    );
  }
}
