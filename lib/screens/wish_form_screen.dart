import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../widgets.dart';

class WishFormScreen extends StatefulWidget {
  const WishFormScreen({super.key, this.item});
  final String? item; // null means a new wish

  @override
  State<WishFormScreen> createState() => _WishFormScreenState();
}

class _WishFormScreenState extends State<WishFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _banner = 'Character';
  int _rarity = 5;

  @override
  Widget build(BuildContext context) {
    final editing = widget.item != null;
    final limit = _banner == 'Weapon' ? 80 : 90;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.canvas,
        title: Text(editing ? 'Edit Wish' : 'Add Wish'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InputDecorator(
                decoration: const InputDecoration(labelText: 'Banner'),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _banner,
                    isDense: true,
                    items: [
                      for (final b in ['Character', 'Weapon', 'Standard'])
                        DropdownMenuItem(value: b, child: Text(b)),
                    ],
                    onChanged: (v) => setState(() => _banner = v!),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: widget.item,
                decoration: const InputDecoration(labelText: 'Item Name'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Enter the item name' : null,
              ),
              const SizedBox(height: 16),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 5, label: Text('5★')),
                  ButtonSegment(value: 4, label: Text('4★')),
                  ButtonSegment(value: 3, label: Text('3★')),
                ],
                selected: {_rarity},
                onSelectionChanged: (s) => setState(() => _rarity = s.first),
              ),
              const SizedBox(height: 16),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Pity Number'),
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  if (n == null || n < 1 || n > limit) {
                    return 'Pity must be between 1 and $limit';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
              if (editing)
                TextButton(
                  onPressed: () async {
                    final ok = await confirmDelete(context, 'wish');
                    if (ok && context.mounted) Navigator.pop(context);
                  },
                  child: const Text('Delete Wish',
                      style: TextStyle(color: AppColors.error)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
