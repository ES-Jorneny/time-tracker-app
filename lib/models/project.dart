class Project {
  final String id;
  final String name;

  Project({required this.id, required this.name});

  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  factory Project.fromJson(Map<String, dynamic> json) =>
      Project(id: json['id'], name: json['name']);
}

class Task {
  final String id;
  final String projectId;
  final String name;

  Task({required this.id, required this.projectId, required this.name});

  Map<String, dynamic> toJson() => {
    'id': id,
    'projectId': projectId,
    'name': name,
  };

  factory Task.fromJson(Map<String, dynamic> json) =>
      Task(id: json['id'], projectId: json['projectId'], name: json['name']);
}

class TimeEntry {
  final String id;
  final String projectId;

  final String taskId;
  final DateTime date;
  final double hours;
  final String note;

  TimeEntry({
    required this.id,
    required this.projectId,
    required this.taskId,
    required this.date,
    required this.hours,
    required this.note,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'projectId': projectId,
    'taskId': taskId,
    'date': date.toIso8601String(),
    'hours': hours,
    'note': note,
  };

  factory TimeEntry.fromJson(Map<String, dynamic> json) => TimeEntry(
    id: json['id'],
    projectId: json['projectId'],
    taskId: json['taskId'],
    date: DateTime.parse(json['date']),
    hours: json['hours'],
    note: json['note'],
  );
}
