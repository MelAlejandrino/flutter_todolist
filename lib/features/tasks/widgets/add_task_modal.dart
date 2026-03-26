import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_list_flutter/features/tasks/state/task_providers.dart';
import 'package:todo_list_flutter/model/task.dart';
import 'package:todo_list_flutter/model/task_status.dart';
import 'package:todo_list_flutter/features/tasks/domain/task_service.dart';

class AddTaskModal extends ConsumerStatefulWidget {
  const AddTaskModal({super.key});

  @override
  ConsumerState<AddTaskModal> createState() => _AddTaskModalState();
}

class _AddTaskModalState extends ConsumerState<AddTaskModal> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  DateTime? _dueDate;
  bool _isSaving = false;
  String? _error;

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    super.dispose();
  }

  /// Pick due date
  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now.add(const Duration(days: 1)),
      firstDate: now.add(const Duration(days: 1)),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
        _error = null; // clear error once due date is picked
      });
    }
  }

  /// Save task and handle validation errors
  Future<void> _saveTask() async {
    setState(() => _error = null);

    final taskName = nameController.text.trim();
    if (taskName.isEmpty || _dueDate == null) {
      setState(() => _error = "Task name and due date are required.");
      return;
    }

    setState(() => _isSaving = true);

    try {
      final newTask = Task(
        name: taskName,
        status: TaskStatus.pending,
        description: descController.text.trim(),
        dueDate: _dueDate!,
      );

      await ref.read(taskListProvider.notifier).addTask(newTask);

      if (mounted) Navigator.pop(context);
    } on TaskValidationException catch (e) {
      // Show the error message from the validation
      setState(() {
        _error = "${e.field}: ${e.message}";
        _isSaving = false;
      });
    } catch (e) {
      // Unexpected error
      setState(() {
        _error = "Failed to save task: $e";
        _isSaving = false;
      });
    }
  }

  bool get _canSave =>
      nameController.text.trim().isNotEmpty && _dueDate != null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Task Name'),
            onChanged: (_) => setState(() {}), // update Save button state
          ),
          const SizedBox(height: 8),
          TextField(
            controller: descController,
            decoration: const InputDecoration(
              labelText: 'Description (optional)',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Due Date: '),
              TextButton(
                onPressed: _pickDueDate,
                child: Text(
                  _dueDate != null
                      ? "${_dueDate!.month}/${_dueDate!.day}/${_dueDate!.year}"
                      : "Select date",
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _canSave && !_isSaving ? _saveTask : null,
                child: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
