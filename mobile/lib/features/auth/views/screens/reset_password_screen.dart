import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../view_models/reset_password_view_model.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/otp_input.dart';
import '../widgets/password_requirements.dart';
import '../widgets/password_validator.dart';
import '../widgets/primary_button.dart';
import '../widgets/resend_code_button.dart';

class reset_password_screen extends StatefulWidget {
  const reset_password_screen({super.key, required this.email});

  final String email;

  @override
  State<reset_password_screen> createState() => reset_password_screen_state();
}

class reset_password_screen_state extends State<reset_password_screen> {
  final form_key = GlobalKey<FormState>();
  final code_controller = TextEditingController();
  final password_controller = TextEditingController();
  final confirm_controller = TextEditingController();

  @override
  void dispose() {
    code_controller.dispose();
    password_controller.dispose();
    confirm_controller.dispose();
    super.dispose();
  }

  void show_message(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> submit(reset_password_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final is_success = await view_model.reset_password(
      widget.email,
      code_controller.text,
      password_controller.text,
      confirm_controller.text,
    );

    if (!mounted) {
      return;
    }

    if (is_success) {
      show_message('Đổi mật khẩu thành công, hãy đăng nhập');
      // Go back to the login screen
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else {
      show_message(view_model.error_message!);
    }
  }

  Future<bool> resend(reset_password_view_model view_model) async {
    final is_success = await view_model.resend(widget.email);

    if (mounted) {
      show_message(
        is_success ? 'Đã yêu cầu mã mới' : view_model.error_message!,
      );
    }
    return is_success;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => reset_password_view_model(),
      child: Consumer<reset_password_view_model>(
        builder: (context, view_model, _) => auth_form_layout(
          title: 'Đặt lại mật khẩu',
          form_key: form_key,
          items: [
            Text(
              'Nếu ${widget.email} có tài khoản, mã OTP đã được gửi tới',
              textAlign: TextAlign.center,
            ),
            otp_input(controller: code_controller),
            auth_text_field(
              label: 'Mật khẩu mới',
              hint: 'Nhập mật khẩu mới',
              icon: Icons.lock_outline,
              controller: password_controller,
              is_password: true,
              validator: validate_password,
            ),
            auth_text_field(
              label: 'Xác nhận mật khẩu',
              hint: 'Nhập lại mật khẩu mới',
              icon: Icons.lock_outline,
              controller: confirm_controller,
              is_password: true,
              validator: (value) => value == password_controller.text
                  ? null
                  : 'Mật khẩu không khớp',
            ),
            password_requirements(controller: password_controller),
            primary_button(
              text: 'Đổi mật khẩu',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
            resend_code_button(on_resend: () => resend(view_model)),
          ],
        ),
      ),
    );
  }
}
