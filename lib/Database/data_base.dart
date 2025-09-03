// lib/database.dart
import 'package:hive/hive.dart';

class Database {
  static final _box = Hive.box("tasksBox");

  // Get all tasks
  // Get all tasks
  List<Map<String, dynamic>> get tasks {
    final rawTasks = _box.get("tasks", defaultValue: []) as List;
    return rawTasks.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  // Save updated tasks
  void _saveTasks(List<Map<String, dynamic>> tasks) {
    _box.put("tasks", tasks);
  }

  // Add task
  void addTask(String title) {
    final currentTasks = tasks;
    currentTasks.add({"title": title, "done": false});
    _saveTasks(currentTasks);
  }

  // Toggle task done
  void toggleTask(int index, bool done) {
    final currentTasks = tasks;
    currentTasks[index]["done"] = done;
    _saveTasks(currentTasks);
  }

  // Delete task
  void deleteTask(int index) {
    final currentTasks = tasks;
    currentTasks.removeAt(index);
    _saveTasks(currentTasks);
  }
}
