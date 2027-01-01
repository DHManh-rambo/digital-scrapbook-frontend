import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';

class auth_header extends StatelessWidget {
  const auth_header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: app_colors.primary,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.photo_camera, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 12),
        Text(
          'Our Memories',
          style: GoogleFonts.pacifico(fontSize: 32, color: app_colors.primary),
        ),
        const Text(
          'Ghi lại từng khoảnh khắc',
          style: TextStyle(color: app_colors.text_grey),
        ),
      ],
    );
  }
}
