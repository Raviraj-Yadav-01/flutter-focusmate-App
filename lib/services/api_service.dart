
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class ApiService {
  final String baseTaskUrl = "https://dummyjson.com/todos";
  final String loginUrl = "https://dummyjson.com/auth/login";
  final String registerUrl = "https://dummyjson.com/users/add";

  Future<String> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"username": username, "password": password}),
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200 && data['token'] != null) {
        return data['token'].toString(); // Yahan guarantee hai ki String hi jayega
      } else {
        // Agar credentials galat hain toh DummyJSON message deta hai
        throw Exception(data['message'] ?? "Invalid Username or Password");
      }
    } catch (e) {
      throw Exception("Login Failed: ${e.toString()}");
    }
  }

  Future<void> register(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(registerUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"username": username, "password": password}),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        final data = json.decode(response.body);
        throw Exception(data['message'] ?? "Registration failed");
      }
    } catch (e) {
      throw Exception("Error: ${e.toString()}");
    }
  }

  Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse(baseTaskUrl));
    if (response.statusCode == 200) {
      final List todos = json.decode(response.body)['todos'];
      return todos.map((e) => Task.fromJson(e)).toList();
    } throw Exception("Failed to fetch tasks");
  }

  Future<Task> addTask(String title) async {
    final response = await http.post(Uri.parse("$baseTaskUrl/add"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"todo": title, "completed": false, "userId": 5}),
    );
    return Task.fromJson(json.decode(response.body));
  }

  Future<Task> updateTask(Task task) async {
    final response = await http.put(Uri.parse("$baseTaskUrl/${task.id}"),
      headers: {"Content-Type": "application/json"},
      body: json.encode({'todo': task.todo, 'completed': task.completed}),
    );
    return Task.fromJson(json.decode(response.body));
  }

  Future<void> deleteTask(int id) async => await http.delete(Uri.parse("$baseTaskUrl/$id"));
}