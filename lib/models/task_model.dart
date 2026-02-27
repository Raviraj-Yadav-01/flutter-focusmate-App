class Task {
  final int id;
  String todo;
  bool completed;
  String? description; // UI mein use ho raha tha isliye add kiya

  Task({
    required this.id,
    required this.todo,
    required this.completed,
    this.description
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    todo: json['todo'] ?? "",
    completed: json['completed'] ?? false,
    description: json['description'] ?? "",
  );

  Map<String, dynamic> toJson() => {
    'todo': todo,
    'completed': completed,
    'userId': 5, // DummyJSON ko userId ki zaroorat hoti hai
  };
}