import 'package:flutter/material.dart';

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Divider(
            height: 2,
            color: theme.colorScheme.primary,
            endIndent: 16,
          ),
        ),
        Text("Or", style: TextStyle(color: theme.colorScheme.primary)),
        Expanded(
          child: Divider(
            height: 2,
            color: theme.colorScheme.primary,
            indent: 16,
          ),
        ),
      ],
    );
  }
}
