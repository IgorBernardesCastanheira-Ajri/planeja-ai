import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  const Task({
    required this.id,
    required this.description,
    required this.date,
    this.isCompleted = false,
  });

  final String id;
  final String description;
  final DateTime date;
  final bool isCompleted;

  Task copyWith({
    String? id,
    String? description,
    DateTime? date,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      description: description ?? this.description,
      date: date ?? this.date,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static String dateKeyFor(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  factory Task.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    final timestamp = data['date'] as Timestamp?;
    final parsedDate = timestamp?.toDate() ?? DateTime.now();

    return Task(
      id: doc.id,
      description: data['description'] as String? ?? '',
      date: DateTime(parsedDate.year, parsedDate.month, parsedDate.day),
      isCompleted: data['isCompleted'] as bool? ?? false,
    );
  }

  Map<String, Object?> toFirestore() {
    final normalizedDate = DateTime(date.year, date.month, date.day);

    return {
      'description': description,
      'date': Timestamp.fromDate(normalizedDate),
      'dateKey': dateKeyFor(normalizedDate),
      'isCompleted': isCompleted,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
