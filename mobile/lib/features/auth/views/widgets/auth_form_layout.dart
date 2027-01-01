import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/staggered_fade_slide.dart';

// Common layout for the registration screens
class auth_form_layout extends StatelessWidget {
  const auth_form_layout({
    super.key,
    required this.title,
    required this.form_key,
    required this.items,
  });

  final String title;
  final GlobalKey<FormState> form_key;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.transparent),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: form_key,
            child: Column(
              children: [
                for (var index = 0; index < items.length; index++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: staggered_fade_slide(
                      index: index,
                      child: items[index],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
