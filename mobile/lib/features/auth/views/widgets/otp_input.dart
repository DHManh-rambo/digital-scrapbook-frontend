import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class otp_input extends StatelessWidget {
  const otp_input({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 6,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: const TextStyle(fontSize: 28, letterSpacing: 16),
      validator: (value) => value?.length == 6 ? null : 'Nhập đủ 6 số',
      decoration: InputDecoration(
        counterText: '',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
