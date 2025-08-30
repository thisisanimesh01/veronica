import 'package:flutter/material.dart';
import 'package:veronica/screens/add_task_screen.dart';
import 'package:veronica/screens/calendar_screen.dart';
import 'package:veronica/screens/notes_screen.dart';
import 'package:veronica/screens/projects_screen.dart';
import 'package:veronica/screens/tasks_screen.dart';
import 'package:veronica/utils/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    TasksScreen(),
    CalendarScreen(),
    ProjectsScreen(),
    NotesScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: const AddTaskScreen(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskSheet,
        elevation: 2.0,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            _buildBottomNavItem(icon: Icons.task_alt, label: "Tasks", index: 0),
            _buildBottomNavItem(icon: Icons.calendar_today, label: "Calendar", index: 1),
            const SizedBox(width: 40), // The space for the FAB
            _buildBottomNavItem(icon: Icons.workspaces_outline, label: "Projects", index: 2),
            _buildBottomNavItem(icon: Icons.note_alt_outlined, label: "Note", index: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({required IconData icon, required String label, required int index}) {
    return IconButton(
      icon: Icon(
        icon,
        color: _selectedIndex == index ? AppTheme.primaryColor : Colors.grey,
      ),
      onPressed: () => _onItemTapped(index),
      tooltip: label,
    );
  }
}