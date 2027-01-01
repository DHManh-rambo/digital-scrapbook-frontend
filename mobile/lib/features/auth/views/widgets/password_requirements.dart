import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import 'password_validator.dart';

// Show which password rules are met while the user types
class password_requirements extends StatelessWidget {
  const password_requirements({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    // Rebuild only this list when the password changes
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final password = value.text;

        return Column(
          children: [
            build_rule('Có ít nhất 8 ký tự', has_min_length(password)),
            build_rule('Có ít nhất 1 chữ viết hoa', has_uppercase(password)),
            build_rule('Có ít nhất 1 chữ viết thường', has_lowercase(password)),
            build_rule('Có ít nhất 1 chữ số', has_number(password)),
          ],
        );
      },
    );
  }

  Widget build_rule(String text, bool is_met) {
    final color = is_met ? Colors.green.shade700 : app_colors.text_grey;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            is_met ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }
}
