import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum StockStatus { high, priority, low }

class StatusChip extends StatelessWidget {
  final StockStatus status;
  final String label;

  const StatusChip({
    super.key,
    required this.status,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    Color textColor;
    Color bgColor;

    switch (status) {
      case StockStatus.high:
        textColor = AppColors.tertiary; // #225200
        bgColor = AppColors.tertiaryContainer; // #2f6d01 / soft tinted actual
        // Wait, the JSON says: High Stock: tertiary text on tertiary_container SOFT TINTED.
        // Tertiary_container is #2F6D01 which is very dark. The HTML used aef681 or a6ed7a background mostly.
        // Let's manually tint it to match the HTML if possible, or use a custom opacity.
        bgColor = AppColors.tertiaryContainer.withOpacity(0.15);
        break;
      case StockStatus.priority:
        textColor = const Color(0xFF003258); // Equivalent to on-secondary-container in some themes, or we just use primary.
        bgColor = AppColors.secondaryContainer; // #d7e3f8
        break;
      case StockStatus.low:
        textColor = AppColors.error; // #ba1a1a
        bgColor = AppColors.errorContainer; // #ffdad6
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
