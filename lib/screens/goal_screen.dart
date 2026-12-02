import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../widgets.dart';

class GoalScreen extends StatefulWidget {
  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  int _primogems = 6400;
  int _fates = 2;
  int _pity = 64;
  bool _guaranteed = false;

  Widget _number(String label, int value, void Function(int) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: '$value',
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(7),
        ],
        decoration: InputDecoration(labelText: label),
        onChanged: (v) => setState(() => onChanged(int.tryParse(v) ?? 0)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final available = _primogems ~/ 160 + _fates;
    final pity = min(_pity, 89);
    final worstCase = (90 - pity) + (_guaranteed ? 0 : 90);
    final needed = max(0, worstCase - available);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const PageHeader(
            'Savings Goal', 'Calculate pulls needed for your target'),
        _number('Primogems', _primogems, (v) => _primogems = v),
        _number('Intertwined Fates', _fates, (v) => _fates = v),
        _number('Current Pity (0 to 89)', _pity, (v) => _pity = v),
        SwitchListTile(
          title: const Text('Guaranteed'),
          value: _guaranteed,
          onChanged: (v) => setState(() => _guaranteed = v),
        ),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Wishes available: $available', style: heading(18)),
              Text('More needed: $needed',
                  style: heading(18).copyWith(color: AppColors.accent)),
              Text('Featured guaranteed within $worstCase wishes'),
            ],
          ),
        ),
      ],
    );
  }
}
