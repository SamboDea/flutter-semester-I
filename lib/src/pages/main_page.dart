import 'package:flutter/material.dart';
import 'package:flutter_app/src/pages/aba.dart';
import '/src/pages/message_page.dart';
import '/src/pages/notification_page.dart';
import '/src/pages/profile_page.dart';
import '/src/pages/shopping_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int curIndex = 2;

  List<Widget> page = [
    ShoppingPage(),
    MessagePage(),
    Aba(),
    NotificationPage(),
    ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[curIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        elevation: 8.1,
        fixedColor: Colors.green,
        selectedFontSize: 12,
        currentIndex: curIndex,
        onTap: (indx) {
          setState(() {
            curIndex = indx;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.shop), label: 'Shopping'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Message'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notification_add),
            label: 'Notification',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
