import 'package:flutter/material.dart';
import 'package:flutter_app/src/element/drawer.dart';

class ShoppingPage extends StatefulWidget {
  const ShoppingPage({super.key});

  @override
  State<ShoppingPage> createState() => _ShoppingPageState();
}

class _ShoppingPageState extends State<ShoppingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: Text('Shopping')),
      body: Container(
        child: Center(
          child: Text(
            'Shoping',
            style: TextStyle(fontSize: 30, color: Colors.green),
          ),
        ),
      ),
    );
  }
}
