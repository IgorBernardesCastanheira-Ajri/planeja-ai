import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/task.dart';
import 'auth_service.dart';
import 'firebase_service.dart';

class TaskStore extends ChangeNotifier {
  TaskStore._();

  static final TaskStore instance = TaskStore._();

  final List<Task> _tasks = [];
  StreamSubscription? _tasksSubscription;
  String? _userId;
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => List.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  String? get error => _error;

  void init() {
    AuthService.instance.authStateChanges.listen(_bindToUser);
    _bindToUser(AuthService.instance.currentUser);
  }

  void _bindToUser(User? user) {
    _tasksSubscription?.cancel();
    _tasks.clear();
    _userId = user?.uid;
    _error = null;

    if (_userId == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    _tasksSubscription = FirebaseService.userTasks(_userId!)
        .orderBy('date', descending: false)
        .snapshots()
        .listen(
      (snapshot) {
        _tasks
          ..clear()
          ..addAll(snapshot.docs.map(Task.fromFirestore));
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _error = error.toString();
        notifyListeners();
      },
    );
  }

  List<Task> tasksForDate(DateTime date) {
    return _tasks.where((task) => Task.isSameDay(task.date, date)).toList()
      ..sort((a, b) {
        if (a.isCompleted != b.isCompleted) {
          return a.isCompleted ? 1 : -1;
        }
        return a.description.compareTo(b.description);
      });
  }

  Future<void> addTask({
    required String description,
    required DateTime date,
  }) async {
    final userId = _userId;
    if (userId == null) {
      throw StateError('Usuário não autenticado.');
    }

    final task = Task(
      id: '',
      description: description.trim(),
      date: DateTime(date.year, date.month, date.day),
    );

    await FirebaseService.userTasks(userId).add(task.toFirestore());
  }

  Future<void> updateTask(Task task, {required String description}) async {
    final userId = _userId;
    if (userId == null) {
      throw StateError('Usuário não autenticado.');
    }

    await FirebaseService.userTasks(userId).doc(task.id).update({
      'description': description.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggleCompleted(Task task) async {
    final userId = _userId;
    if (userId == null) {
      throw StateError('Usuário não autenticado.');
    }

    await FirebaseService.userTasks(userId).doc(task.id).update({
      'isCompleted': !task.isCompleted,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  void dispose() {
    _tasksSubscription?.cancel();
    super.dispose();
  }
}
