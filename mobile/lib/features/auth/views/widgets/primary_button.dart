import 'package:material_ui/material_ui.dart';

class primary_button extends StatelessWidget {
  const primary_button({
    super.key,
    required this.text,
    required this.is_loading,
    required this.on_pressed,
  });

  final String text;
  final bool is_loading;
  final VoidCallback on_pressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: is_loading ? null : on_pressed,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: is_loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(text),
      ),
    );
  }
}
