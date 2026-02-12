import 'package:flutter/material.dart';
import 'package:tasfk_manager/ui/screens/cancle_task_screen.dart';
import 'package:tasfk_manager/ui/screens/completed_task_screen.dart';
import 'package:tasfk_manager/ui/screens/new_task_screen.dart';
import 'package:tasfk_manager/ui/screens/progress_task_screen.dart';

class MainNavBarHolderScreens extends StatefulWidget {
  const MainNavBarHolderScreens({super.key});

  @override
  State<MainNavBarHolderScreens> createState() =>
      _MainNavBarHolderScreensState();
}

class _MainNavBarHolderScreensState extends State<MainNavBarHolderScreens> {
  int _selectedIndex = 0;

  List<Widget> _screens = [
    NewTaskScreen(),
    ProgressTaskScreen(),
    CompletedTaskScreen(),
    CancleTaskScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          _selectedIndex = index;
          setState(() {});
        },

        destinations: [
          NavigationDestination(icon: Icon(Icons.refresh), label: 'New Task'),
          NavigationDestination(icon: Icon(Icons.done_all), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.done_all), label: 'Completed'),
          NavigationDestination(icon: Icon(Icons.close), label: 'Cancelled'),

        ],
      ),
    );
  }
}
