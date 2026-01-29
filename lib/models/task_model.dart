import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  String id;
  String title;
  String description;
  String categoryId;
  String userId;
  DateTime dueDate;
  bool isCompleted;
  DateTime? completedDate;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.categoryId,
    required this.userId,
    required this.dueDate,
    this.isCompleted = false,
    this.completedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'categoryId': categoryId,
      'userId': userId,
      'dueDate': Timestamp.fromDate(dueDate),
      'isCompleted': isCompleted,
      'completedDate': completedDate != null ? Timestamp.fromDate(completedDate!) : null,
    };
  }

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    DateTime parseDate(dynamic date) {
      if (date is Timestamp) return date.toDate();
      return DateTime.now();
    }

    return TaskModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      categoryId: data['categoryId'] ?? 'Work',
      userId: data['userId'] ?? '',
      dueDate: parseDate(data['dueDate']),
      isCompleted: data['isCompleted'] ?? false,
      completedDate: data['completedDate'] != null ? parseDate(data['completedDate']) : null,
    );
  }
}