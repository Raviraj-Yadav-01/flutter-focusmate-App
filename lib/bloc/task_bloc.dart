

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusmate/bloc/task_event.dart';
import 'package:focusmate/bloc/task_state.dart';

import '../models/task_model.dart';
import '../services/api_service.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final ApiService api;
  TaskBloc(this.api) : super(TaskInitial()) {
    on<FetchTasks>((event, emit) async {
      emit(TaskLoading());
      try { emit(TaskLoaded(await api.getTasks())); }
      catch (e) { emit(TaskError(e.toString())); }
    });

    on<AddTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        try {
          final task = await api.addTask(event.title);
          task.description = event.description;
          task.completed = event.completed;
          emit(TaskLoaded(List<Task>.from((state as TaskLoaded).tasks)..add(task)));
        } catch (_) {}
      }
    });

    on<UpdateTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        try {
          final updated = await api.updateTask(event.task);
          final tasks = (state as TaskLoaded).tasks.map((t) => t.id == updated.id ? updated : t).toList();
          emit(TaskLoaded(tasks));
        } catch (_) {}
      }
    });

    on<DeleteTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        try {
          await api.deleteTask(event.task.id);
          emit(TaskLoaded((state as TaskLoaded).tasks.where((t) => t.id != event.task.id).toList()));
        } catch (_) {}
      }
    });
  }
}