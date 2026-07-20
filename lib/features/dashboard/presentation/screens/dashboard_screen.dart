import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/glass_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFD4AF37), Color(0xFFB8960C)],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('مرحباً، أستاذ أحمد',
                                  style: Theme.of(context).textTheme.titleMedium),
                              Text('حلقة الفجر - مسجد النور',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Stack(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.notifications_outlined),
                              onPressed: () {},
                            ),
                            Positioned(
                              top: 8, right: 8,
                              child: Container(
                                width: 8, height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    delegate: SliverChildListDelegate([
                      _StatCard(
                        icon: Icons.people,
                        value: '248',
                        label: 'الطلاب',
                        color: const Color(0xFF00695C),
                        onTap: () => context.push('/students'),
                      ),
                      _StatCard(
                        icon: Icons.calendar_today,
                        value: '12',
                        label: 'الحلقات',
                        color: const Color(0xFFD4AF37),
                        onTap: () => context.push('/sessions'),
                      ),
                      _StatCard(
                        icon: Icons.menu_book,
                        value: '86',
                        label: 'الجلسات',
                        color: const Color(0xFF1565C0),
                        onTap: () => context.push('/sessions'),
                      ),
                      _StatCard(
                        icon: Icons.trending_up,
                        value: '94%',
                        label: 'الحضور',
                        color: const Color(0xFF2E7D32),
                        onTap: () => context.push('/reports'),
                      ),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
                    child: Row(
                      children: [
                        Container(
                          width: 4, height: 24,
                          decoration: BoxDecoration(
                            color: const Color(0xFFD4AF37),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text('جلسات اليوم',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _SessionCard(
                        title: 'حلقة التحفيظ - الفجر',
                        time: '٥:٠٠ ص - ٦:٣٠ ص',
                        location: 'مسجد النور',
                        status: SessionCardStatus.active,
                        studentsCount: 8,
                        completedCount: 3,
                        onTap: () => context.push('/sessions/1'),
                      ),
                      _SessionCard(
                        title: 'حلقة التجويد - المغرب',
                        time: '٧:٣٠ م - ٩:٠٠ م',
                        location: 'مركز الفرقان',
                        status: SessionCardStatus.upcoming,
                        studentsCount: 12,
                        completedCount: 0,
                        onTap: () => context.push('/sessions/2'),
                      ),
                      _SessionCard(
                        title: 'حلقة المراجعة - العصر',
                        time: '٤:٠٠ م - ٥:٣٠ م',
                        location: 'مسجد الرحمة',
                        status: SessionCardStatus.completed,
                        studentsCount: 6,
                        completedCount: 6,
                        onTap: () => context.push('/sessions/3'),
                      ),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
                    child: Row(
                      children: [
                        Container(
                          width: 4, height: 24,
                          decoration: BoxDecoration(
                            color: const Color(0xFF00695C),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text('إجراءات سريعة',
                            style: Theme.of(context).textTheme.titleLarge),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _QuickActionButton(
                          icon: Icons.add_circle_outline,
                          label: 'جلسة جديدة',
                          color: const Color(0xFFD4AF37),
                          onTap: () => context.push('/sessions'),
                        ),
                        _QuickActionButton(
                          icon: Icons.person_add_outlined,
                          label: 'طالب جديد',
                          color: const Color(0xFF00695C),
                          onTap: () => context.push('/students'),
                        ),
                        _QuickActionButton(
                          icon: Icons.assessment_outlined,
                          label: 'تقرير سريع',
                          color: const Color(0xFF1565C0),
                          onTap: () => context.push('/reports'),
                        ),
                        _QuickActionButton(
                          icon: Icons.share_outlined,
                          label: 'مشاركة',
                          color: const Color(0xFF2E7D32),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              )),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

enum SessionCardStatus { active, upcoming, completed }

class _SessionCard extends StatelessWidget {
  final String title;
  final String time;
  final String location;
  final SessionCardStatus status;
  final int studentsCount;
  final int completedCount;
  final VoidCallback onTap;

  const _SessionCard({
    required this.title,
    required this.time,
    required this.location,
    required this.status,
    required this.studentsCount,
    required this.completedCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color statusColor;
    String statusText;
    switch (status) {
      case SessionCardStatus.active:
        statusColor = const Color(0xFF009688);
        statusText = 'نشطة';
        break;
      case SessionCardStatus.upcoming:
        statusColor = const Color(0xFFD4AF37);
        statusText = 'قادمة';
        break;
      case SessionCardStatus.completed:
        statusColor = const Color(0xFF2E7D32);
        statusText = 'منتهية';
        break;
    }

    return GlassCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        )),
                    const SizedBox(height: 4),
                    Text('🕐 $time | 📍 $location',
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: completedCount / studentsCount,
            backgroundColor: isDark
                ? Colors.white.withOpacity(0.05)
                : Colors.black.withOpacity(0.05),
            valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            borderRadius: BorderRadius.circular(4),
            minHeight: 6,
          ),
          const SizedBox(height: 8),
          Text('$completedCount / $studentsCount طالب تم تسجيلهم',
              style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Text(label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }
}
