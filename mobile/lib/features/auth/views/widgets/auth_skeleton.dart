import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/skeleton_box.dart';

class auth_skeleton extends StatelessWidget {
  const auth_skeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              skeleton_box(height: 66, width: 66),
              SizedBox(height: 16),
              skeleton_box(height: 36, width: 200),
              SizedBox(height: 40),
              skeleton_box(height: 56),
              SizedBox(height: 24),
              skeleton_box(height: 56),
              SizedBox(height: 40),
              skeleton_box(height: 52),
            ],
          ),
        ),
      ),
    );
  }
}
