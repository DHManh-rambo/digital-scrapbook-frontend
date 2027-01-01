import 'package:material_ui/material_ui.dart';

class google_button extends StatelessWidget {
  const google_button({super.key, required this.on_pressed});

  final VoidCallback on_pressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: on_pressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text('G   Tiếp tục với Google'),
      ),
    );
  }
}
