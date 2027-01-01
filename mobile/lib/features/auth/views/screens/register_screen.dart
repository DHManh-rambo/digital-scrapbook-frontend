import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/models/register_request.dart';
import '../../view_models/register_view_model.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/primary_button.dart';
import 'verify_otp_screen.dart';
import '../widgets/gender_selector.dart';

class register_screen extends StatefulWidget {
  const register_screen({super.key});

  @override
  State<register_screen> createState() => register_screen_state();
}

class register_screen_state extends State<register_screen> {
  final form_key = GlobalKey<FormState>();
  final name_controller = TextEditingController();
  final email_controller = TextEditingController();
  final phone_controller = TextEditingController();
  final date_controller = TextEditingController();
  String? gender;

  @override
  void dispose() {
    name_controller.dispose();
    email_controller.dispose();
    phone_controller.dispose();
    date_controller.dispose();
    super.dispose();
  }

  // Format: YYYY-MM-DD
  Future<void> pick_date() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      date_controller.text = date.toIso8601String().substring(0, 10);
    }
  }

  // Return null for an empty optional field
  String? optional_value(TextEditingController controller) {
    final value = controller.text.trim();
    return value.isEmpty ? null : value;
  }

  Future<void> submit(register_view_model view_model) async {
    if (!form_key.currentState!.validate()) {
      return;
    }

    final email = email_controller.text.trim().toLowerCase();
    final is_success = await view_model.register(
      register_request(
        name: name_controller.text.trim(),
        email: email,
        phone: optional_value(phone_controller),
        date_of_birth: optional_value(date_controller),
        gender: gender,
      ),
    );

    if (!mounted) {
      return;
    }

    if (is_success) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => verify_otp_screen(email: email)),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(view_model.error_message!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => register_view_model(),
      child: Consumer<register_view_model>(
        builder: (context, view_model, _) => auth_form_layout(
          title: 'Đăng ký',
          form_key: form_key,
          items: [
            auth_text_field(
              label: 'Họ tên',
              hint: 'Nhập họ tên',
              icon: Icons.person_outline,
              controller: name_controller,
              validator: (value) {
                final name = value?.trim() ?? '';
                return name.isNotEmpty && name.length <= 100
                    ? null
                    : 'Họ tên từ 1 đến 100 ký tự';
              },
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
            auth_text_field(
              label: 'Số điện thoại (không bắt buộc)',
              hint: '0912345678',
              icon: Icons.phone_outlined,
              controller: phone_controller,
              keyboard_type: TextInputType.phone,
              validator: (value) {
                final phone = value?.trim() ?? '';
                final is_valid =
                    phone.isEmpty || RegExp(r'^(\+84|0)\d{9}$').hasMatch(phone);
                return is_valid ? null : 'Số điện thoại không hợp lệ';
              },
            ),
            auth_text_field(
              label: 'Ngày sinh (không bắt buộc)',
              hint: 'Chọn ngày sinh',
              icon: Icons.cake_outlined,
              controller: date_controller,
              on_tap: pick_date,
            ),
            gender_selector(
              selected_value: gender,
              on_changed: (value) => setState(() => gender = value),
            ),
            primary_button(
              text: 'Tiếp tục',
              is_loading: view_model.is_loading,
              on_pressed: () => submit(view_model),
            ),
          ],
        ),
      ),
    );
  }
}
