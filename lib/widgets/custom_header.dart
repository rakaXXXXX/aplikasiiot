import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/custom_painters.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomHeader({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.onBackPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: RoundedTopClipper(),
      child: Container(
        padding: EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 25),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.lightBlue,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Row(
          children: [
            if (showBackButton)
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: onBackPressed ?? () => Navigator.pop(context),
              )
            else
              Icon(Icons.menu, color: Colors.white, size: AppSizes.headerIconSize),
            
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.headerTitle,
                textAlign: TextAlign.center,
              ),
            ),
            
            if (!showBackButton)
              Icon(Icons.notifications_none, color: Colors.white, size: AppSizes.headerIconSize)
            else
              SizedBox(width: AppSizes.headerIconSize), // Spacer
          ],
        ),
      ),
    );
  }
}