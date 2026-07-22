import 'package:flutter/material.dart';

class TodoTask {
  final String id;
  final String title;
  final String time;
  final Color priorityColor;
  final List<String> avatars; // Now stores avatar IDs (e.g., '1','2','3')
  final bool isDone;
  final String date; // Format: 'YYYY-MM-DD'

  TodoTask({
    required this.id,
    required this.title,
    required this.time,
    required this.priorityColor,
    required this.avatars,
    required this.isDone,
    required this.date,
  });
}

// Returns avatar URL for a given avatar ID
// Using DiceBear as it supports CORS out of the box for Flutter Web
String avatarUrl(String id) {
  return 'https://api.dicebear.com/7.x/notionists/png?seed=$id&size=96';
}

// Get face name for accessibility
String avatarName(String id) {
  switch (id) {
    case '1': return 'Emily';
    case '2': return 'James';
    case '3': return 'Sarah';
    case '4': return 'Mike';
    case '5': return 'Linda';
    default: return 'User';
  }
}

// Dummy data
final List<TodoTask> dummyTasks = [
  TodoTask(id: '1', title: 'Morning Routine Check', time: '7:00 - 07:30 AM', priorityColor: const Color(0xFF90B582), avatars: ['1'], isDone: true, date: '2026-01-07'),
  TodoTask(id: '2', title: 'Review To-Do List', time: '9:00 - 09:15 AM', priorityColor: const Color(0xFF90B582), avatars: ['2'], isDone: true, date: '2026-01-07'),
  TodoTask(id: '3', title: 'Attend Team Meeting', time: '10:00 - 11:00 AM', priorityColor: const Color(0xFFE57373), avatars: ['1', '2', '3'], isDone: false, date: '2026-01-07'),
  TodoTask(id: '4', title: 'Client Follow-Up', time: '2:00 - 2:30 PM', priorityColor: const Color(0xFFE8B273), avatars: ['4'], isDone: false, date: '2026-01-07'),
  TodoTask(id: '5', title: 'Prepare Documents for Meeting', time: '3:00 - 4:00 PM', priorityColor: const Color(0xFFE8B273), avatars: ['5'], isDone: false, date: '2026-01-07'),
  TodoTask(id: '6', title: 'Team Sync-up Meeting', time: '4:00 - 5:00 PM', priorityColor: const Color(0xFFE57373), avatars: ['2', '3', '6'], isDone: false, date: '2026-01-07'),
  // Date 6
  TodoTask(id: '7', title: 'Prepare Presentation', time: '9:00 - 10:30 AM', priorityColor: const Color(0xFFE8B273), avatars: ['1', '2'], isDone: false, date: '2026-01-06'),
  TodoTask(id: '8', title: 'Email Follow-up', time: '11:00 - 11:30 AM', priorityColor: const Color(0xFF90B582), avatars: ['1'], isDone: true, date: '2026-01-06'),

  // Date 8
  TodoTask(id: '9', title: 'Design Review', time: '1:00 - 2:00 PM', priorityColor: const Color(0xFFE57373), avatars: ['3', '4'], isDone: false, date: '2026-01-08'),
  TodoTask(id: '10', title: 'Client Call', time: '3:00 - 3:30 PM', priorityColor: const Color(0xFFE8B273), avatars: ['5'], isDone: false, date: '2026-01-08'),
  TodoTask(id: '11', title: 'Update Dashboard', time: '4:00 - 5:00 PM', priorityColor: const Color(0xFF90B582), avatars: ['1'], isDone: false, date: '2026-01-08'),

  // Date 9
  TodoTask(id: '12', title: 'Sprint Planning', time: '10:00 - 11:30 AM', priorityColor: const Color(0xFFE57373), avatars: ['1', '2', '3', '+2'], isDone: false, date: '2026-01-09'),

  // Date 10
  TodoTask(id: '13', title: 'Code Review', time: '9:00 - 10:00 AM', priorityColor: const Color(0xFFE8B273), avatars: ['4', '5'], isDone: false, date: '2026-01-10'),
  TodoTask(id: '14', title: 'Fix Bug #402', time: '10:30 - 11:30 AM', priorityColor: const Color(0xFFE57373), avatars: ['1'], isDone: false, date: '2026-01-10'),
  TodoTask(id: '15', title: 'Lunch with Team', time: '12:00 - 1:00 PM', priorityColor: const Color(0xFF90B582), avatars: ['1', '2', '+4'], isDone: false, date: '2026-01-10'),
  TodoTask(id: '16', title: 'Write Documentation', time: '2:00 - 4:00 PM', priorityColor: const Color(0xFFE8B273), avatars: ['1'], isDone: false, date: '2026-01-10'),

  // Date 11
  TodoTask(id: '17', title: '1-on-1 with Manager', time: '10:00 - 10:30 AM', priorityColor: const Color(0xFFE57373), avatars: ['1', '2'], isDone: false, date: '2026-01-11'),
  TodoTask(id: '18', title: 'Weekly Wrap-up', time: '4:00 - 5:00 PM', priorityColor: const Color(0xFF90B582), avatars: ['1'], isDone: false, date: '2026-01-11'),
];
