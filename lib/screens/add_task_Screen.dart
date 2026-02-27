
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;
  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.todo ?? "");
    _descController = TextEditingController(text: widget.task?.description ?? "");
    _isCompleted = widget.task?.completed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.task != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Task" : "Add New Task")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Task Title", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: "Description", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text("Completed"),
              value: _isCompleted,
              onChanged: (val) => setState(() => _isCompleted = val),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                onPressed: () {
                  if (_titleController.text.trim().isEmpty) return;

                  if (isEdit) {
                    widget.task!.todo = _titleController.text.trim();
                    widget.task!.description = _descController.text.trim();
                    widget.task!.completed = _isCompleted;
                    context.read<TaskBloc>().add(UpdateTaskEvent(widget.task!));
                  } else {
                    context.read<TaskBloc>().add(AddTaskEvent(
                      title: _titleController.text.trim(),
                      description: _descController.text.trim(),
                      completed: _isCompleted,
                    ));
                  }
                  Navigator.pop(context);
                },
                child: Text(isEdit ? "UPDATE" : "SAVE", style: const TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}