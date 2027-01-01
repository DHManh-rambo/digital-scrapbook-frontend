import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/staggered_fade_slide.dart';
import '../../../home/views/screens/home_screen.dart';
import '../../view_models/login_view_model.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/google_button.dart';
import '../widgets/primary_button.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class login_screen extends StatefulWidget {
  const login_screen({super.key});

  @override
  State<login_screen> createState() => login_screen_state();
}

class login_screen_state extends State<login_screen> {
  final form_key = GlobalKey<FormState>();
  final email_controller = TextEditingController();
  final password_controller = TextEditingController();

  @override
  void dispose() {
    email_controller.dispose();
    password_controller.dispose();
    super.dispose();
  }

  void show_message(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> submit(login_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final is_success = await view_model.login(
      email_controller.text,
      password_controller.text,
    );

    if (!mounted) {
      return;
    }

    if (is_success) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const home_screen()));
    } else {
      show_message(view_model.error_message!);
    }
  }

  Future<void> submit_google(login_view_model view_model) async {
    if (view_model.is_loading) {
      return;
    }

    final is_success = await view_model.login_with_google();

    if (!mounted) {
      return;
    }

    if (is_success) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const home_screen()));
    } else if (view_model.error_message != null) {
      show_message(view_model.error_message!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => login_view_model(),
      child: Consumer<login_view_model>(
        builder: (context, view_model, _) {
          final items = <Widget>[
            const auth_header(),
            auth_text_field(
              label: 'Email',
              hint: 'Nhập email của bạn',
              icon: Icons.mail_outline,
              controller: email_controller,
              keyboard_type: TextInputType.emailAddress,
              validator: (value) => value != null && value.contains('@')
                  ? null
                  : 'Email không hợp lệ',
            ),
            auth_text_field(
              label: 'Mật khẩu',
              hint: 'Nhập mật khẩu',
              icon: Icons.lock_outline,
              controller: password_controller,
              is_password: true,
              validator: (value) => value != null && value.isNotEmpty
                  ? null
                  : 'Vui lòng nhập mật khẩu',
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const forgot_password_screen(),
                    ),
                  );
                },
                child: const Text('Quên mật khẩu?'),
              ),
            ),
            primary_button(
              text: 'Đăng nhập',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
            const Center(child: Text('hoặc')),
            google_button(on_pressed: () => submit_google(view_model)),
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const register_screen()),
                );
              },
              child: const Text('Chưa có tài khoản? Đăng ký'),
            ),
          ];

          return Scaffold(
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
        },
      ),
    );
  }
}
