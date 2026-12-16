import 'package:flutter/material.dart';
import '../../shared/widgets/main_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.name = 'Administrator', this.email = 'admin@example.com'});

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const MainAppBar(title: 'Profile'),
        body: ListView(padding: const EdgeInsets.all(24), children: [
          CircleAvatar(radius: 40, child: Text(name.isEmpty ? '?' : name[0].toUpperCase(), style: Theme.of(context).textTheme.headlineMedium)),
          const SizedBox(height: 16),
          Center(child: Text(name, style: Theme.of(context).textTheme.titleLarge)),
          Center(child: Text(email, style: Theme.of(context).textTheme.bodyMedium)),
          const SizedBox(height: 24),
          const ListTile(leading: Icon(Icons.settings_outlined), title: Text('Settings'), trailing: Icon(Icons.chevron_right)),
          const ListTile(leading: Icon(Icons.help_outline), title: Text('Help'), trailing: Icon(Icons.chevron_right)),
        ]),
      );
}
