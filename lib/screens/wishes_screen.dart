import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../widgets.dart';
import 'wish_form_screen.dart';

/// Stage 1: sample list. Saving real records comes in the next stage.
class WishesScreen extends StatelessWidget {
  const WishesScreen({super.key});

  static const _samples = [
    ('Furina', 5, 78),
    ('Bennett', 4, 69),
    ('Xiangling', 4, 60),
  ];

  void _openForm(BuildContext context, {String? item}) {
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => WishFormScreen(item: item)));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeader('Wish History', 'Sample records'),
        FilledButton.icon(
          onPressed: () => _openForm(context),
          icon: const Icon(Icons.add),
          label: const Text('Log New Wish'),
        ),
        const SizedBox(height: 16),
        for (final (name, stars, pity) in _samples)
          Card(
            color: AppColors.card,
            child: ListTile(
              title: Text(name),
              subtitle: Text('$stars★'),
              trailing: Text('Pity $pity'),
              onTap: () => _openForm(context, item: name),
            ),
          ),
      ],
    );
  }
}
