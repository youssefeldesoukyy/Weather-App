import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () => onTap(0),
            child: Icon(Icons.home,
                color: currentIndex == 0 ? Colors.white : Colors.white60,
                size: currentIndex == 0 ? 30 : 26),
          ),
          GestureDetector(
            onTap: () => onTap(1),
            child: Icon(Icons.search,
                color: currentIndex == 1 ? Colors.white : Colors.white60,
                size: currentIndex == 1 ? 30 : 26),
          ),
        ],
      ),
    );
  }
}