// lib/models/task_model.dart - COMPLETE VERSION
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Task {
  String id;
  String title;
  String description;
  String status; // pending, in-progress, completed
  int priority; // 1-5
  DateTime dueDate;
  DateTime createdAt;
  List<String> tags;

  Task({
    this.id = '',
    required this.title,
    this.description = '',
    this.status = 'pending',
    this.priority = 3,
    required this.dueDate,
    DateTime? createdAt,
    this.tags = const [],
  }) : createdAt = createdAt ?? DateTime.now();

  String get formattedDate => DateFormat('MMM dd, yyyy').format(dueDate);
  
  Color get priorityColor {
    switch (priority) {
      case 5: return Colors.red;
      case 4: return Colors.orange;
      case 3: return Colors.yellow[700]!;
      case 2: return Colors.blue;
      case 1: return Colors.green;
      default: return Colors.grey;
    }
  }

  String get priorityText {
    switch (priority) {
      case 5: return 'Critical';
      case 4: return 'High';
      case 3: return 'Medium';
      case 2: return 'Low';
      case 1: return 'Very Low';
      default: return 'Normal';
    }
  }

  Color get statusColor {
    switch (status) {
      case 'completed': return Colors.green;
      case 'in-progress': return Colors.blue;
      case 'pending': return Colors.orange;
      default: return Colors.grey;
    }
  }
}

// ⭐⭐⭐ IMPORTANT: Make sure this MockData class exists ⭐⭐⭐
class MockData {
  static List<Task> getMockTasks() {
    return [
      Task(
        id: '1',
        title: 'Complete Flutter Project',
        description: 'Finish todo app with all features',
        status: 'in-progress',
        priority: 5,
        dueDate: DateTime.now().add(const Duration(days: 2)),
        tags: ['College', 'Important'],
      ),
      Task(
        id: '2',
        title: 'Buy Groceries',
        description: 'Milk, Eggs, Bread',
        status: 'pending',
        priority: 3,
        dueDate: DateTime.now().add(const Duration(hours: 3)),
        tags: ['Personal'],
      ),
      Task(
        id: '3',
        title: 'Study for Exams',
        description: 'Mathematics final exam',
        status: 'pending',
        priority: 4,
        dueDate: DateTime.now().add(const Duration(days: 5)),
        tags: ['Study'],
      ),
      Task(
        id: '4',
        title: 'Meeting with Guide',
        description: 'Discuss project progress',
        status: 'completed',
        priority: 4,
        dueDate: DateTime.now().subtract(const Duration(days: 1)),
        tags: ['College'],
      ),
    ];
  }

  // ⭐⭐⭐ ADD THIS METHOD - THIS IS WHAT'S MISSING! ⭐⭐⭐
  static Map<String, int> getStats() {
    return {
      'total': 12,
      'completed': 4,
      'pending': 5,
      'inProgress': 3,
      'today': 2,
    };
  }
}