
import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String title;
  final String description;
  final String taskType;
  final String locationArea;
  final String userId;
  final Timestamp timestamp;

  Task({
    required this.title,
    required this.description,
    required this.taskType,
    required this.locationArea,
    required this.userId,
    required this.timestamp,
  });
}
