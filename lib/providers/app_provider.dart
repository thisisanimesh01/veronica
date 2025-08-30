import 'package:flutter/material.dart';
import 'package:veronica/models/note.dart';
import 'package:veronica/models/project.dart';
import 'package:veronica/models/task.dart';
import 'package:veronica/utils/db_helper.dart';

class AppProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();

  List<Task> _tasks = [];
  List<Note> _notes = [];
  List<Project> _projects = [];

  List<Task> get tasks => _tasks;
  List<Task> get pendingTasks => _tasks.where((task) => !task.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((task) => task.isCompleted).toList();
  
  List<Note> get notes => _notes;
  List<Project> get projects => _projects;

  AppProvider() {
    // Fetch initial data when the provider is created
    fetchAllData();
  }

  void fetchAllData() async {
    await fetchTasks();
    await fetchNotes();
    await fetchProjects();
  }

  // Task Methods
  Future<void> fetchTasks() async {
    _tasks = await _dbHelper.getTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await _dbHelper.insertTask(task);
    await fetchTasks(); // Refresh list from DB
  }

  Future<void> updateTask(Task task) async {
    await _dbHelper.updateTask(task);
    await fetchTasks();
  }

  Future<void> toggleTaskCompletion(Task task) async {
    task.isCompleted = !task.isCompleted;
    await updateTask(task);
  }

  Future<void> deleteTask(int id) async {
    await _dbHelper.deleteTask(id);
    await fetchTasks();
  }

  // Note Methods
  Future<void> fetchNotes() async {
    _notes = await _dbHelper.getNotes();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _dbHelper.insertNote(note);
    await fetchNotes();
  }

  // Project Methods
  Future<void> fetchProjects() async {
    _projects = await _dbHelper.getProjects();
    notifyListeners();
  }

  Future<void> addProject(Project project) async {
    await _dbHelper.insertProject(project);
    await fetchProjects();
  }
}