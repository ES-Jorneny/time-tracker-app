import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';

import '../models/project.dart';

class TimeEntryProvider extends ChangeNotifier {
  final LocalStorage storage = LocalStorage('time_tracker');
  List<Project> projects = [];
  List<Task> tasks = [];
  List<TimeEntry> entries = [];

  TimeEntryProvider() {
    _loadData();
  }

  void _loadData() async {
    await storage.ready;
    projects = (storage.getItem('projects') as List?)?.map((e) => Project.fromJson(e)).toList() ?? [];
    tasks = (storage.getItem('tasks') as List?)?.map((e) => Task.fromJson(e)).toList() ?? [];
    entries = (storage.getItem('entries') as List?)?.map((e) => TimeEntry.fromJson(e)).toList() ?? [];
    notifyListeners();
  }

  void _save() {
    storage.setItem('projects', projects.map((e) => e.toJson()).toList());
    storage.setItem('tasks', tasks.map((e) => e.toJson()).toList());
    storage.setItem('entries', entries.map((e) => e.toJson()).toList());
  }

  void addProject(Project p) {
    projects.add(p);
    _save();
    notifyListeners();
  }

  void addTask(Task t) {
    tasks.add(t);
    _save();
    notifyListeners();
  }

  void addEntry(TimeEntry e) {
    entries.add(e);
    _save();
    notifyListeners();
  }

  void deleteEntry(String id) {
    entries.removeWhere((e) => e.id == id);
    _save();
    notifyListeners();
  }

  void deleteTask(String taskId) {
    tasks.removeWhere((t) => t.id == taskId);
    entries.removeWhere((e) => e.taskId == taskId); // remove related entries
    _save();
    notifyListeners();
  }
  void deleteProject(String projectId) {
    projects.removeWhere((p) => p.id == projectId);
    tasks.removeWhere((t) => t.projectId == projectId);
    entries.removeWhere((e) => e.projectId == projectId);
    _save();
    notifyListeners();
  }


  List<TimeEntry> getEntriesByProject(String projectId) => entries.where((e) => e.projectId == projectId).toList();
}