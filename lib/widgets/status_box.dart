import 'package:flutter/material.dart';

class StatusBox extends StatelessWidget {
  final String? value;
  final String label;
  final Color color;
  final IconData? icon;
  final bool isComfort;

  const StatusBox({
    super.key,
    this.value,
    required this.label,
    required this.color,
    this.icon,
    this.isComfort = false,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = value ?? '--';

    return Container(
      // HAPUS width: 100 biar bisa ikut Expanded/Grid
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Area atas biar tinggi konsisten
          SizedBox(
            height: 56,
            child: Center(
              child: isComfort
                  ? Icon(icon ?? Icons.check_circle, color: color, size: 32)
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        displayValue,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.85),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
