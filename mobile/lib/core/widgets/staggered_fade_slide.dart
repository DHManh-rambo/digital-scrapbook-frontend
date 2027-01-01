import 'package:material_ui/material_ui.dart';

// Each item appears a bit later than the item before it
class staggered_fade_slide extends StatelessWidget {
  const staggered_fade_slide({
    super.key,
    required this.index,
    required this.child,
  });

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delay_ms = index * 80;
    final total_ms = delay_ms + 400;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total_ms),
      curve: Interval(delay_ms / total_ms, 1, curve: Curves.easeOut),
      child: child,
      builder: (context, value, item) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - value)),
            child: item,
          ),
        );
      },
    );
  }
}
