import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class skeleton_box extends StatefulWidget {
  const skeleton_box({
    super.key,
    required this.height,
    this.width = double.infinity,
  });

  final double height;
  final double width;

  @override
  State<skeleton_box> createState() => skeleton_box_state();
}

class skeleton_box_state extends State<skeleton_box>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
    lowerBound: 0.4,
  )..repeat(reverse: true);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: controller,
      child: Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          color: app_colors.skeleton,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
