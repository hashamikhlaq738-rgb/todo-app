import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback toggleDone;
  final VoidCallback deleteTask;

  const TaskTile({
    super.key,
    required this.task,
    required this.toggleDone,
    required this.deleteTask,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: task.isDone,
        onChanged: (value) => toggleDone(),
      ),
      title: Text(
        task.title,
    
        style: TextStyle(
          decoration:
              task.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: IconButton(
        icon: Icon(Icons.delete),
        onPressed: deleteTask,
      ),
    );
  }
}