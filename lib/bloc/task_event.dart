import '../models/task_model.dart';

abstract class TaskEvent {}

class FetchTasks extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String title, description;
  final bool completed;
  AddTaskEvent({
    required this.title,
    required this.description,
    required this.completed,
  });
}

class UpdateTaskEvent extends TaskEvent {
  final Task task;
  UpdateTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final Task task;
  DeleteTaskEvent(this.task);
}
