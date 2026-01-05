import 'package:flutter/material.dart';
import '../services/task_service.dart';

class TaskController extends ChangeNotifier {
  final service = TaskService();
  List tasks = [];

  Future<void> fetchTasks() async {
    tasks = await service.getTasks();
    notifyListeners();
  }
}
