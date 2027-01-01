import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../view_models/forgot_password_view_model.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/primary_button.dart';
import 'reset_password_screen.dart';

class forgot_password_screen extends StatefulWidget {
  const forgot_password_screen({super.key});

  @override
  State<forgot_password_screen> createState() => forgot_password_screen_state();
}

class forgot_password_screen_state extends State<forgot_password_screen> {
  final form_key = GlobalKey<FormState>();
  final email_controller = TextEditingController();

  @override
  void dispose() {
    email_controller.dispose();
    super.dispose();
  }

  Future<void> submit(forgot_password_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final email = email_controller.text.trim().toLowerCase();
    final is_success = await view_model.send_code(email);

    if (!mounted) {
      return;
    }

    if (is_success) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => reset_password_screen(email: email)),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(view_model.error_message!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => forgot_password_view_model(),
      child: Consumer<forgot_password_view_model>(
        builder: (context, view_model, _) => auth_form_layout(
          title: 'Quên mật khẩu',
          form_key: form_key,
          items: [
            const Text(
              'Nhập email của bạn để nhận mã OTP',
              textAlign: TextAlign.center,
            ),
            auth_text_field(
              label: 'Email',
              hint: 'Nhập email',
              icon: Icons.mail_outline,
              controller: email_controller,
              keyboard_type: TextInputType.emailAddress,
              validator: (value) => value != null && value.contains('@')
                  ? null
                  : 'Email không hợp lệ',
            ),
            primary_button(
              text: 'Gửi mã',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
          ],
        ),
      ),
    );
  }
}
