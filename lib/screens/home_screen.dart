import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../widgets.dart';
import 'login_screen.dart';

/// Stage 1: the numbers are sample values.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _pityCard(String title, int pity, int limit) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: heading(16)),
          const SizedBox(height: 8),
          Text('$pity / $limit', style: heading(28)),
          const SizedBox(height: 8),
          AppProgress(pity / limit, color: AppColors.accent),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Image.asset('assets/logo.png', width: 48),
            const SizedBox(width: 12),
            const Expanded(
                child: PageHeaderInline('PityPal', 'Wish & Pity Tracker')),
            TextButton(
              onPressed: () => Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const LoginScreen())),
              child: const Text('Log Out',
                  style: TextStyle(color: AppColors.subtext)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _pityCard('Character Event', 64, 90),
        _pityCard('Weapon Event', 38, 80),
        AppCard(child: Text('42 wishes you can afford', style: heading(18))),
        AppCard(child: Text("Today's Tasks: 2 of 4 done", style: heading(16))),
      ],
    );
  }
}

class PageHeaderInline extends StatelessWidget {
  const PageHeaderInline(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: heading()),
        Text(subtitle,
            style: const TextStyle(color: AppColors.subtext, fontSize: 13)),
      ],
    );
  }
}
