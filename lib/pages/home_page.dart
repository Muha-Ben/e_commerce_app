import 'package:e_commerce_app/components/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // this _selectedIndex is to controll nav bar
  int _selectedIndex = 0;
  // this method will update our selected index
  void navgateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: MyBottomNavBar(
        onTabChange: (index) => navgateBottomBar(index),
      ),
      body: Center(child: Text(_selectedIndex.toString())),
    );
  }
}
