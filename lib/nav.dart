import 'package:flutter/material.dart';

import 'package:flutter_project1/widgets/bottom_navbar.dart';

import 'package:flutter_project1/home.dart';
import 'package:flutter_project1/profile_screen.dart';
import 'package:flutter_project1/categories.dart';
import 'package:flutter_project1/cart.dart';
import 'package:flutter_project1/orders.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _HomeState();
}

class _HomeState extends State<MainScreen> {
  int currentIndex = 0;
  final List<Widget> pages = [
    Home(),
    CategoriesScreen(),
    Cart(),
    Orders(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
