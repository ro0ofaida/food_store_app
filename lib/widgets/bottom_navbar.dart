import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,

      type: BottomNavigationBarType.fixed,

      selectedItemColor: const Color(0xffFF5E00),
      unselectedItemColor: const Color(0xff6D3805),

      selectedFontSize: 12,
      unselectedFontSize: 12,

      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Shop'),

        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),

        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),

        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          label: 'Orders',
        ),

        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    );
  }
}
