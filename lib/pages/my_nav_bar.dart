import 'package:flutter/material.dart';
import 'package:hospital_app/pages/schedule_page.dart';
import 'package:hospital_app/pages/setting_page.dart';

import 'home_page.dart';
import 'message_page.dart';

class MyNavBar extends StatefulWidget {
  const MyNavBar({super.key});

  @override
  State<MyNavBar> createState() => _MyNavBarState();
}

class _MyNavBarState extends State<MyNavBar> {

  int selectedIndex = 0;

  final screens = [
    MyHomePage(),
    MessagePage(),
    SchedulePage(),
    SettingPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.black,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),
          currentIndex: selectedIndex,
          onTap: (index){
            setState(() {
              selectedIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble),label: "Messages"),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined),label: "Schedule"),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Settings"),
          ]),
    );
  }
}
