import 'dart:convert';

// A simple Task model representing a to-do item
// purpose of this model is to define the structure of a task object
class Task {
  final String id; // why string? why not int? 
  final String title;
  final DateTime createdAt;
  final bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.createdAt,
    this.isDone = false,
  });

  // what if we miss this copywith method? 
  // Convert a Task object into a Map
  Task copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    bool? isDone,
  }) {
    return Task(
      id:
          id ??
          this.id, // what can we use in place of "this" keyword? function parameters?
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      isDone: isDone ?? this.isDone,
    );
  }

  // what if we miss this toMap method? 
  // Convert a Task object into a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'createdAt': createdAt
          .toUtc().toIso8601String(), // (millisecondsSinceEpoch), toIso8601String used to convert DateTime to string
      'isDone': isDone,
    };
  }

  // what if we miss this fromMap method?
  // Convert a Map into a Task object
  factory Task.fromMap(Map<String, dynamic> map) {
    if (map['id'] == null || map['title'] == null || map['createdAt'] == null){
      throw FormatException("Missing required fields in map");
    }
    return Task(
      id: map['id'] as String, // map['id'] is String ? map['id'] as String : ''
      title: map['title'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String).toUtc(),
      isDone: map['isDone'] as bool? ?? false,
    );
  }

  // this method is used to convert a Task object to a JSON string
  String toJson() => json.encode(toMap());

  // this method is used to create a Task object from a JSON string
  factory Task.fromJson(String source) => Task.fromMap(json.decode(source));
}
