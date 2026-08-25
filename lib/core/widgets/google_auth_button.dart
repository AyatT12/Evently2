import 'package:evently2/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GoogleAuthButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  const GoogleAuthButton({super.key, required this.label, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomButton(
      onPressed: onPressed,

      backgroundColor: theme.colorScheme.surface,
      icon: FaIcon(
        FontAwesomeIcons.google,
        size: 30,
        color: theme.colorScheme.primary,
      ),
      label: Text(
        label,
        style: theme.textTheme.labelMedium!.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
