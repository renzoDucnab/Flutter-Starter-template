import 'package:flutter/material.dart';

/// Reusable enum for menu options
enum Menu { account, settings, signOut }

/// Reusable More Icon with Popup Menu
class MoreIcon extends StatelessWidget {
  final void Function(Menu)? onSelected;

  const MoreIcon({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Menu>(
      icon: const Icon(Icons.more_vert, color: Colors.white),
      offset: const Offset(0, 40),
      onSelected: onSelected ?? (Menu item) {},
      itemBuilder:
          (BuildContext context) => const <PopupMenuEntry<Menu>>[
            PopupMenuItem<Menu>(value: Menu.account, child: Text('Account')),
            PopupMenuItem<Menu>(value: Menu.settings, child: Text('Settings')),
            PopupMenuItem<Menu>(value: Menu.signOut, child: Text('Sign Out')),
          ],
    );
  }
}
