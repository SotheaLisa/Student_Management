import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import '../../shared/widgets/main_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.name = 'Administrator', this.email = 'admin@example.com'});

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Profile'),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Center(
              child: CircleAvatar(
                radius: 43,
                backgroundColor: AppColors.lightBlue,
                child: Text(
                  name.isEmpty ? '?' : name[0].toUpperCase(),
                  style: const TextStyle(color: AppColors.primary, fontSize: 30, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(child: Text(name, style: Theme.of(context).textTheme.titleLarge)),
            const SizedBox(height: 4),
            Center(child: Text(email, style: Theme.of(context).textTheme.bodyMedium)),
            const SizedBox(height: 28),
            _ProfileItem(icon: Icons.settings_outlined, title: 'Settings'),
            const SizedBox(height: 10),
            _ProfileItem(icon: Icons.help_outline_rounded, title: 'Help'),
          ],
        ),
      );
}

class _ProfileItem extends StatelessWidget {
  const _ProfileItem({required this.icon, required this.title});
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: ListTile(
          leading: Icon(icon, color: AppColors.primary),
          title: Text(title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
          trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
        ),
      );
}
