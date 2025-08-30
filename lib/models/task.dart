enum Priority { High, Medium, Low }

class Task {
  final int? id;
  final String title;
  final String description;
  final Priority priority;
  final DateTime creationDate;
  bool isCompleted;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.creationDate,
    this.isCompleted = false,
  });

  // Convert a Task into a Map. The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority.toString().split('.').last, // Store priority as a string
      'creationDate': creationDate.toIso8601String(),
      'isCompleted': isCompleted ? 1 : 0, // Store boolean as integer
    };
  }

  // Convert a Map into a Task.
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      priority: Priority.values.firstWhere(
        (e) => e.toString() == 'Priority.${map['priority']}',
        orElse: () => Priority.Medium,
      ),
      creationDate: DateTime.parse(map['creationDate']),
      isCompleted: map['isCompleted'] == 1,
    );
  }
}