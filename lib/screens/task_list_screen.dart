
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import 'add_task_Screen.dart';
import 'login_screen.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<TaskBloc>().add(FetchTasks());
    return Scaffold(
      appBar: AppBar(title: const Text("Tasks"), actions: [
        IconButton(icon: const Icon(Icons.logout), onPressed: () async {
          (await SharedPreferences.getInstance()).clear();
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
        })
      ]),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) return const Center(child: CircularProgressIndicator());
          if (state is TaskLoaded) {
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, i) {
                final t = state.tasks[i];
                return ListTile(
                  title: Text(t.todo),
                  leading: Checkbox(value: t.completed, onChanged: (v) {
                    t.completed = v!; context.read<TaskBloc>().add(UpdateTaskEvent(t));
                  }),
                  trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => context.read<TaskBloc>().add(DeleteTaskEvent(t))),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTaskScreen(task: t))),
                );
              },
            );
          }
          return const Center(child: Text("Error or No Data"));
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTaskScreen())), child: const Icon(Icons.add)),
    );
  }
}