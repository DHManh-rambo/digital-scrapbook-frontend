import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../home/views/screens/home_screen.dart';
import '../../view_models/set_password_view_model.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/password_requirements.dart';
import '../widgets/password_validator.dart';
import '../widgets/primary_button.dart';

class set_password_screen extends StatefulWidget {
  const set_password_screen({super.key, required this.registration_token});

  final String registration_token;

  @override
  State<set_password_screen> createState() => set_password_screen_state();
}

class set_password_screen_state extends State<set_password_screen> {
  final form_key = GlobalKey<FormState>();
  final password_controller = TextEditingController();
  final confirm_controller = TextEditingController();

  @override
  void dispose() {
    password_controller.dispose();
    confirm_controller.dispose();
    super.dispose();
  }

  Future<void> submit(set_password_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final is_success = await view_model.set_password(
      widget.registration_token,
      password_controller.text,
      confirm_controller.text,
    );

    if (!mounted) {
      return;
    }

    if (is_success) {
      // Remove all old screens so the user cannot go back
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const home_screen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(view_model.error_message!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => set_password_view_model(),
      child: Consumer<set_password_view_model>(
        builder: (context, view_model, _) => auth_form_layout(
          title: 'Đặt mật khẩu',
          form_key: form_key,
          items: [
            auth_text_field(
              label: 'Mật khẩu',
              hint: 'Nhập mật khẩu',
              icon: Icons.lock_outline,
              controller: password_controller,
              is_password: true,
              validator: validate_password,
            ),
            auth_text_field(
              label: 'Xác nhận mật khẩu',
              hint: 'Nhập lại mật khẩu',
              icon: Icons.lock_outline,
              controller: confirm_controller,
              is_password: true,
              validator: (value) => value == password_controller.text
                  ? null
                  : 'Mật khẩu không khớp',
            ),
            password_requirements(controller: password_controller),
            primary_button(
              text: 'Kích hoạt tài khoản',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
          ],
        ),
      ),
    );
  }
}
