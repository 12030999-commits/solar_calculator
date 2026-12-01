import 'package:flutter/material.dart';

import '../app_colors.dart';

// One result box: an icon, a label, a big value and a small detail line.
class ResultCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String details;
  final bool highlighted; // the orange card for daily consumption

  const ResultCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.details,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = highlighted ? AppColors.dark : AppColors.grey;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.sun : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: highlighted ? null : Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.dark,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.sun),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),
                Text(details, style: TextStyle(fontSize: 13, color: textColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
