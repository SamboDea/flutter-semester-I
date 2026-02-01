import 'package:flutter/material.dart';
import 'package:flutter_app/src/element/drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text('HomePage')),
      body: Center(
        child: Text(
          'home',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
      ),
    );
  }
}
