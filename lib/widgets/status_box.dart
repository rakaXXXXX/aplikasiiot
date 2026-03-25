import 'package:flutter/material.dart';

class StatusBox extends StatelessWidget {
  final String? value;
  final String label;
  final Color color;
  final IconData? icon;
  final bool isComfort;

  const StatusBox({
    Key? key,
    this.value,
    required this.label,
    required this.color,
    this.icon,
    this.isComfort = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        children: [
          // Bagian atas dengan value atau icon
          Container(
            padding: EdgeInsets.only(top: 15, bottom: 10),
            child: isComfort
                ? Icon(icon, color: color, size: 32)
                : Text(
                    value!,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
          ),
          // Label dengan background color yang lebih gelap
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.3),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}