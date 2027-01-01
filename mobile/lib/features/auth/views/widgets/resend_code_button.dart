import 'dart:async';

import 'package:material_ui/material_ui.dart';

// A button that must wait 60 seconds between two codes
class resend_code_button extends StatefulWidget {
  const resend_code_button({super.key, required this.on_resend});

  // Return true when a new code was requested
  final Future<bool> Function() on_resend;

  @override
  State<resend_code_button> createState() => resend_code_button_state();
}

class resend_code_button_state extends State<resend_code_button> {
  Timer? timer;
  int seconds_left = 0;
  bool is_sending = false;

  @override
  void initState() {
    super.initState();
    start_countdown();
  }

  @override
  void dispose() {
    timer?.cancel();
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

  Future<void> resend() async {
    setState(() => is_sending = true);
    final is_success = await widget.on_resend();

    if (!mounted) {
      return;
    }

    setState(() {
      is_sending = false;
      if (is_success) {
        start_countdown();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: seconds_left > 0 || is_sending ? null : resend,
      child: Text(
        seconds_left > 0 ? 'Gửi lại mã sau $seconds_left giây' : 'Gửi lại mã',
      ),
    );
  }
}
