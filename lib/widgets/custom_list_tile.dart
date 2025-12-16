import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final String? label; // Optional label
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final String screen;

  const CustomListTile({
    super.key,
    required this.title,
    this.label,
    this.icon,
    this.trailing,
    this.onTap,
    this.screen = '',
  });

  @override
  Widget build(BuildContext context) {
    if (screen == 'Profile') {
      return ListTile(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null)
              Text(
                label!,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        trailing: trailing ?? const Icon(CupertinoIcons.forward, size: 18),
        onTap: onTap,
      );
    } else {
      return ListTile(
        title: Text(title),
        leading: icon != null ? Icon(icon) : null,
        trailing: trailing ?? const Icon(CupertinoIcons.forward, size: 18),
        onTap: onTap,
      );
    }
  }
}
