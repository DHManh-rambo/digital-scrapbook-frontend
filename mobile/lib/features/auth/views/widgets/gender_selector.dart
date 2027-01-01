import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class gender_selector extends StatelessWidget {
  const gender_selector({
    super.key,
    required this.selected_value,
    required this.on_changed,
  });

  final String? selected_value;
  final ValueChanged<String?> on_changed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Giới tính (không bắt buộc)',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            build_option(value: 'male', label: 'Nam', icon: Icons.male),
            const SizedBox(width: 12),
            build_option(value: 'female', label: 'Nữ', icon: Icons.female),
            const SizedBox(width: 12),
            build_option(
              value: 'other',
              label: 'Khác',
              icon: Icons.transgender,
            ),
          ],
        ),
      ],
    );
  }

  Widget build_option({
    required String value,
    required String label,
    required IconData icon,
  }) {
    final is_selected = selected_value == value;
    final content_color = is_selected ? Colors.white : app_colors.primary;

    return Expanded(
      // Tap the selected card again to clear the choice
      child: GestureDetector(
        onTap: () => on_changed(is_selected ? null : value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: is_selected ? app_colors.primary : Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: content_color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: is_selected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
