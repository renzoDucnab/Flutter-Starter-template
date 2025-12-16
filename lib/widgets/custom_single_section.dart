import 'package:flutter/material.dart';

class SingleSection extends StatelessWidget {
  final String?
  title; // make title nullable to allow for optional title and to prevent null errors when title is not provided
  final List<Widget> children;

  const SingleSection({super.key, this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        // Conditionally render title if it's not null
        if (title != null)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title!.toUpperCase(),
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(fontSize: 16),
            ),
          ),
        Container(
          width: double.infinity,
          color: Colors.white,
          child: Column(children: children),
        ),
      ],
    );
  }
}
