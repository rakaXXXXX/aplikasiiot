import 'package:flutter/material.dart';
import '../utils/constants.dart';

BoxDecoration neumorphicCardDecoration() {
  return BoxDecoration(
    color: Colors.white.withOpacity(0.6),
    borderRadius: BorderRadius.circular(AppSizes.borderRadius),
    boxShadow: [
      BoxShadow(
        color: Colors.blue.shade50,
        offset: Offset(-5, -5),
        blurRadius: 10,
      ),
      BoxShadow(
        color: Colors.grey.shade300,
        offset: Offset(5, 5),
        blurRadius: 10,
      ),
    ],
  );
}

class NeumorphicCard extends StatelessWidget {
  final Widget child;
  final double? padding;
  final double? borderRadius;

  const NeumorphicCard({
    Key? key,
    required this.child,
    this.padding,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding ?? AppSizes.cardPadding),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade50,
            offset: Offset(-5, -5),
            blurRadius: 10,
          ),
          BoxShadow(
            color: Colors.grey.shade300,
            offset: Offset(5, 5),
            blurRadius: 10,
          ),
        ],
      ),
      child: child,
    );
  }
}