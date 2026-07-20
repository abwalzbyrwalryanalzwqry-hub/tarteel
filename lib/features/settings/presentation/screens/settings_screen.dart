import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/glass_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Account Section
          _SectionTitle(title: 'الحساب'),
          GlassCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.person_outline,
                  title: 'الملف الشخصي',
                  subtitle: 'أحمد محمد - معلم',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.notifications_outlined,
                  title: 'الإشعارات',
                  subtitle: 'مفعل',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.security_outlined,
                  title: 'الأمان',
                  subtitle: 'تغيير كلمة المرور',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // App Settings
          _SectionTitle(title: 'إعدادات التطبيق'),
          GlassCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.language,
                  title: 'اللغة',
                  subtitle: 'العربية',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: isDark ? Icons.dark_mode : Icons.light_mode,
                  title: 'المظهر',
                  subtitle: isDark ? 'داكن' : 'فاتح',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.sync,
                  title: 'المزامنة',
                  subtitle: 'تلقائي',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.save,
                  title: 'الحفظ التلقائي',
                  subtitle: 'مفعل',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Data Section
          _SectionTitle(title: 'البيانات'),
          GlassCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.delete_outline,
                  title: 'سلة المحذوفات',
                  subtitle: '5 عناصر',
                  onTap: () => context.push('/trash'),
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.history,
                  title: 'سجل التدقيق',
                  subtitle: 'عرض السجل',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.download,
                  title: 'نسخ احتياطي',
                  subtitle: 'آخر نسخة: اليوم',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // About Section
          _SectionTitle(title: 'حول'),
          GlassCard(
            child: Column(
              children: [
                _SettingTile(
                  icon: Icons.info_outline,
                  title: 'عن التطبيق',
                  subtitle: 'ترتيل v1.0.0',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'سياسة الخصوصية',
                  onTap: () {},
                ),
                const Divider(height: 1),
                _SettingTile(
                  icon: Icons.help_outline,
                  title: 'المساعدة والدعم',
                  onTap: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Logout
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => context.go('/login'),
              icon: const Icon(Icons.logout),
              label: const Text('تسجيل الخروج'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC62828),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, right: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Colors.grey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFD4AF37)),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      trailing: const Icon(Icons.arrow_back_ios, size: 16),
      onTap: onTap,
    );
  }
}
