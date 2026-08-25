import 'package:evently2/core/utils/app_assets.dart';
import 'package:evently2/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ProfilePicture extends StatelessWidget {
  const ProfilePicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 124,
      width: 124,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(62),
          bottomLeft: Radius.circular(62),
          bottomRight: Radius.circular(62),
        ),
      ),
      child: Image.asset(Assets.imagesRouteImage, fit: BoxFit.contain),
    );
  }
}
