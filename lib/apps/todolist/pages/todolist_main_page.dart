import 'package:flutter/material.dart';
import 'todolist_create_voice_page.dart';
import '../widgets/tab_home.dart';
import '../widgets/tab_my_task.dart';
import '../widgets/tab_calendar.dart';
import '../widgets/tab_notification.dart';
import '../widgets/tab_profile.dart';

class TodolistMainPage extends StatefulWidget {
  const TodolistMainPage({super.key});

  @override
  State<TodolistMainPage> createState() => _TodolistMainPageState();
}

class _TodolistMainPageState extends State<TodolistMainPage> {
  int _currentIndex = 2; // Default to Calendar as shown in design

  Widget _getTab(int index) {
    switch (index) {
      case 0:
        return const TabHome(key: ValueKey('home'));
      case 1:
        return const TabMyTask(key: ValueKey('task'));
      case 2:
        return const TabCalendar(key: ValueKey('calendar'));
      case 3:
        return const TabNotification(key: ValueKey('notif'));
      case 4:
        return const TabProfile(key: ValueKey('profile'));
      default:
        return const TabCalendar(key: ValueKey('calendar'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F4),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0.0, 0.05),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: _getTab(_currentIndex),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _currentIndex == 2 ? FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const TodolistCreateVoicePage()));
        },
        backgroundColor: const Color(0xFF90B582),
        child: const Icon(Icons.add, color: Colors.white),
      ) : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF90B582),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          elevation: 0, // Handled by Container
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'My Task'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendar'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: 'Notification'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
