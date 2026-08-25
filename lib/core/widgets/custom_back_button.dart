import 'package:evently2/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () => Navigator.maybePop(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.only(left: 6),
        decoration: BoxDecoration(
          color: isDark ? Colors.transparent : AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: isDark ? Border.all(color: AppColors.strokeDark) : null,
        ),
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 16,
          color: isDark ? AppColors.white : AppColors.backgroundDark,
        ),
      ),
    );
  }
}
