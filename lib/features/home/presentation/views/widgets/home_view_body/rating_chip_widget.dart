import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';

class RatingChipWidget extends StatelessWidget {
  final String label;
  final double value;
  final double selected;
  final ValueChanged<double> onTap;

  const RatingChipWidget({
    super.key,
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSel = selected == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSel,
      onSelected: (_) => onTap(value),
      selectedColor: AppColors.primary.withValues(alpha: 0.1),
      labelStyle: TextStyle(
        color: isSel ? AppColors.primary : AppColors.onBackground,
        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(color: isSel ? AppColors.primary : Colors.grey[300]!),
    );
  }
}
