import 'package:flutter/material.dart';
// import 'package:my_app/route.dart';

class BottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  // void _handleTap(int index) {
  //   widget.onItemSelected(index);

  //   String route;
  //   switch (index) {
  //     case 0:
  //       route = AppRoutes.home;
  //       break;
  //     case 1:
  //       route = AppRoutes.services;
  //       break;
  //     case 2:
  //       route = AppRoutes.settings;
  //       break;
  //     case 3:
  //       route = AppRoutes.profile;
  //       break;
  //     default:
  //       return;
  //   }

  //   // Replace current screen instead of stacking
  //   Navigator.pushReplacementNamed(context, route);
  // }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: widget.selectedIndex,
      // onDestinationSelected: _handleTap,
      onDestinationSelected: widget.onItemSelected,
      animationDuration: const Duration(milliseconds: 300),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.build_outlined),
          selectedIcon: Icon(Icons.build),
          label: 'Services',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: 'Settings',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
