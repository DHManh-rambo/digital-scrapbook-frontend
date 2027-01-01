import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../view_models/verify_otp_view_model.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/otp_input.dart';
import '../widgets/primary_button.dart';
import 'set_password_screen.dart';

class verify_otp_screen extends StatefulWidget {
  const verify_otp_screen({super.key, required this.email});

  final String email;

  @override
  State<verify_otp_screen> createState() => verify_otp_screen_state();
}

class verify_otp_screen_state extends State<verify_otp_screen> {
  final form_key = GlobalKey<FormState>();
  final code_controller = TextEditingController();
  Timer? timer;
  int seconds_left = 0;

  @override
  void initState() {
    super.initState();
    start_countdown();
  }

  @override
  void dispose() {
    timer?.cancel();
    code_controller.dispose();
    super.dispose();
  }

  void start_countdown() {
    timer?.cancel();
    seconds_left = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (current_timer) {
      setState(() => seconds_left--);
      if (seconds_left == 0) {
        current_timer.cancel();
      }
    });
  }

  void show_message(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> submit(verify_otp_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final is_success = await view_model.verify(
      widget.email,
      code_controller.text,
    );

    if (!mounted) {
      return;
    }

    if (is_success) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => set_password_screen(
            registration_token: view_model.registration_token!,
          ),
        ),
      );
    } else {
      show_message(view_model.error_message!);
    }
  }

  Future<void> resend(verify_otp_view_model view_model) async {
    final is_success = await view_model.resend(widget.email);

    if (!mounted) {
      return;
    }

    if (is_success) {
      setState(start_countdown);
      show_message('Đã gửi mã mới');
    } else {
      show_message(view_model.error_message!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => verify_otp_view_model(),
      child: Consumer<verify_otp_view_model>(
        builder: (context, view_model, _) => auth_form_layout(
          title: 'Xác thực OTP',
          form_key: form_key,
          items: [
            Text(
              'Nhập mã đã gửi tới ${widget.email}',
              textAlign: TextAlign.center,
            ),
            otp_input(controller: code_controller),
            primary_button(
              text: 'Xác nhận',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
            TextButton(
              onPressed: seconds_left > 0 || view_model.is_loading
                  ? null
                  : () => resend(view_model),
              child: Text(
                seconds_left > 0
                    ? 'Gửi lại mã sau $seconds_left giây'
                    : 'Gửi lại mã',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
