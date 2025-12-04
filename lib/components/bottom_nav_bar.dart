import 'package:flutter/material.dart';

class MyBottomNavBar extends StatefulWidget {
  final Function(int) onTabChange;

  const MyBottomNavBar({super.key, required this.onTabChange});

  @override
  _MyBottomNavBarState createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  int selectedIndex = 0;

  void handleTap(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onTabChange(index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(
              Icons.home,
              color: selectedIndex == 0 ? Colors.black : Colors.grey,
            ),
            onPressed: () => handleTap(0),
          ),
          IconButton(
            icon: Icon(
              Icons.shopping_bag,
              color: selectedIndex == 1 ? Colors.black : Colors.grey,
            ),
            onPressed: () => handleTap(1),
          ),
        ],
      ),
    );
  }
}
