import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import '../widgets.dart';

class Task {
  Task(this.title, {this.done = false});
  String title;
  bool done;
}

class DailiesScreen extends StatefulWidget {
  const DailiesScreen({super.key});

  @override
  State<DailiesScreen> createState() => _DailiesScreenState();
}

class _DailiesScreenState extends State<DailiesScreen> {
  // Stage 1: kept in memory only, so changes reset when the app closes.
  final List<Task> _tasks = [
    Task('Daily commissions', done: true),
    Task('Spend resin'),
  ];

  Future<void> _editTask([Task? task]) async {
    var text = task?.title ?? '';
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(task == null ? 'Add Daily Task' : 'Edit Task'),
        content: TextFormField(
          initialValue: text,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Task name'),
          onChanged: (v) => text = v,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(context, text.trim()),
              child: const Text('Save')),
        ],
      ),
    );
    if (result == null || result.isEmpty) return;
    setState(() {
      if (task == null) {
        _tasks.add(Task(result));
      } else {
        task.title = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final done = _tasks.where((t) => t.done).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        PageHeader('Daily Tasks', '$done of ${_tasks.length} done'),
        AppProgress(_tasks.isEmpty ? 0 : done / _tasks.length),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _editTask,
          icon: const Icon(Icons.add),
          label: const Text('Add Daily Task'),
        ),
        const SizedBox(height: 16),
        if (_tasks.isEmpty) const Center(child: Text('No tasks yet')),
        for (final task in _tasks)
          Card(
            color: AppColors.card,
            child: ListTile(
              leading: Checkbox(
                value: task.done,
                onChanged: (v) => setState(() => task.done = v!),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                    decoration:
                        task.done ? TextDecoration.lineThrough : null),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () => _editTask(task),
                      icon: const Icon(Icons.edit)),
                  IconButton(
                    onPressed: () async {
                      if (await confirmDelete(context, 'task') && mounted) {
                        setState(() => _tasks.remove(task));
                      }
                    },
                    icon: const Icon(Icons.delete, color: AppColors.error),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
