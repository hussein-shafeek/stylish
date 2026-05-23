import 'package:flutter/material.dart';
import 'package:stylish/core/utils/app_colors.dart';

class SortOptionTile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final String selected;
  final ValueChanged<String> onTap;

  const SortOptionTile({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSel = selected == value;
    return ListTile(
      leading: Icon(icon, color: isSel ? AppColors.primary : Colors.grey),
      title: Text(title, style: TextStyle(fontWeight: isSel ? FontWeight.bold : FontWeight.normal, color: isSel ? AppColors.primary : AppColors.onBackground)),
      trailing: isSel ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
      onTap: () {
        onTap(value);
        Navigator.pop(context);
      },
    );
  }
}
