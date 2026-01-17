// ignore_for_file: file_names, library_private_types_in_public_api

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ToDoListScreen extends StatefulWidget {
  const ToDoListScreen({super.key});

  @override
  _ToDoListScreenState createState() => _ToDoListScreenState();
}

class _ToDoListScreenState extends State<ToDoListScreen> {
  late SharedPreferences _prefs;
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _initSharedPreferences();
  }

  Future<void> _initSharedPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    _loadTasks();
  }

  void _loadTasks() {
    final List<String>? taskStrings = _prefs.getStringList('tasks');
    if (taskStrings != null) {
      setState(() {
        tasks = taskStrings
            .map((taskString) => Task.fromJson(jsonDecode(taskString)))
            .toList();
      });
    }
  }

  Future<void> _saveTasks() async {
    final List<String> taskStrings = tasks
        .map((task) => jsonEncode(task.toJson()))
        .toList();
    await _prefs.setStringList('tasks', taskStrings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To Do List')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return TaskItem(
                  task: tasks[index],
                  onDelete: () {
                    _showDeleteConfirmationDialog(index);
                  },
                  onCompleteToggle: () {
                    setState(() {
                      tasks[index].isCompleted = !tasks[index].isCompleted;
                      _saveTasks();
                    });
                  },
                  onEdit: () {
                    _showEditTaskDialog(index);
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: _showAddTaskDialog,
              child: const Text('Add Task'),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddTaskDialog() async {
    TextEditingController taskController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Task'),
          content: TextField(
            controller: taskController,
            decoration: const InputDecoration(labelText: 'Task'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks.add(Task(name: taskController.text));
                  _saveTasks();
                });
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _showEditTaskDialog(int index) async {
    TextEditingController taskController = TextEditingController();
    taskController.text = tasks[index].name;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Task'),
          content: TextField(
            controller: taskController,
            decoration: const InputDecoration(labelText: 'Task'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks[index].name = taskController.text;
                  _saveTasks();
                });
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(int index) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: const Text('Are you sure you want to delete this task?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Cancel deletion
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks.removeAt(index);
                  _saveTasks();
                });
                Navigator.pop(context); // Confirm deletion
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}

class Task {
  String name;
  bool isCompleted;

  Task({required this.name, this.isCompleted = false});

  Map<String, dynamic> toJson() {
    return {'name': name, 'isCompleted': isCompleted};
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(name: json['name'], isCompleted: json['isCompleted']);
  }
}

class TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;
  final VoidCallback onCompleteToggle;
  final VoidCallback onEdit;

  const TaskItem({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onCompleteToggle,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        task.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          decoration: task.isCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          IconButton(
            icon: Icon(task.isCompleted ? Icons.undo : Icons.check),
            onPressed: onCompleteToggle,
          ),
          IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
        ],
      ),
    );
  }
}
