import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile.dart';
import 'reminder.dart';
import 'calender.dart';
import 'dashboard_screen.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key, this.userName = ''}); 
  final String userName;

  @override
  State<Homepage> createState() => _HomeTabState();
}

class _HomeTabState extends State<Homepage> {
  int currentIndex = 0;
  String userName = '';
  late List<Widget> pages = [SizedBox(), SizedBox(), SizedBox(), SizedBox()];

  @override
  void initState() {
    super.initState();
    loadUsername();
  }

  void loadUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String name = widget.userName.isNotEmpty ? widget.userName : (prefs.getString('userName') ?? '');

    setState(() {
      userName = name;
      pages = [
        DashboardScreen(userName: userName),
        ReminderPage(),
        CalendarPage(),
        ProfileScreen(userName:userName,userEmail:userName)
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (userName.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => currentIndex = index),
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Reminder'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
