import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_list_flutter/model/task_status.dart';

class IconStatus extends StatelessWidget {
  final TaskStatus status;

  const IconStatus({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case TaskStatus.completed:
        return const Icon(Icons.check_circle, color: Colors.green);
      case TaskStatus.pending:
      default:
        return const Icon(Icons.radio_button_unchecked);
    }
  }
}
