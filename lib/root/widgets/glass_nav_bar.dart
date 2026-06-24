import 'dart:ui';

import 'package:flutter/material.dart';

class RootView extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color activeColor;
  final Color inactiveColor;

  const RootView({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavIcon(
                icon: Icons.home_rounded,
                index: 0,
                currentIndex: currentIndex,
                onTap: onTap,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _NavIcon(
                icon: Icons.list_alt_rounded,
                index: 1,
                currentIndex: currentIndex,
                onTap: onTap,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              const SizedBox(width: 40), // مكان الـ FAB
              _NavIcon(
                icon: Icons.location_on_rounded,
                index: 3,
                currentIndex: currentIndex,
                onTap: onTap,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
              _NavIcon(
                icon: Icons.person_rounded,
                index: 4,
                currentIndex: currentIndex,
                onTap: onTap,
                activeColor: activeColor,
                inactiveColor: inactiveColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color activeColor;
  final Color inactiveColor;

  const _NavIcon({
    required this.icon,
    required this.index,
    required this.currentIndex,
    required this.onTap,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Icon(
        icon,
        size: 26,
        color: isActive ? activeColor : inactiveColor,
      ),
    );
  }
}
