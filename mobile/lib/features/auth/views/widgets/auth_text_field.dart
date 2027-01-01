import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class auth_text_field extends StatefulWidget {
  const auth_text_field({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.is_password = false,
    this.keyboard_type,
    this.on_tap,
    this.validator,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool is_password;
  final TextInputType? keyboard_type;
  // When set, the field cannot be typed in
  final VoidCallback? on_tap;
  final String? Function(String?)? validator;

  @override
  State<auth_text_field> createState() => auth_text_field_state();
}

class auth_text_field_state extends State<auth_text_field> {
  bool is_hidden = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: widget.is_password && is_hidden,
          keyboardType: widget.keyboard_type,
          readOnly: widget.on_tap != null,
          onTap: widget.on_tap,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(
              color: app_colors.hint_text,
              fontWeight: FontWeight.w300,
            ),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(widget.icon, color: app_colors.primary),
            suffixIcon: widget.is_password
                ? IconButton(
                    icon: Icon(
                      is_hidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () => setState(() => is_hidden = !is_hidden),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
