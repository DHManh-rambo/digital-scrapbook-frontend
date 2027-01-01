import 'package:material_ui/material_ui.dart';

import '../../../auth/data/services/session_service.dart';
import '../../../auth/views/screens/login_screen.dart';

class home_screen extends StatelessWidget {
  const home_screen({super.key});

  // Temporary logout: only removes tokens on this device
  Future<void> logout(BuildContext context) async {
    final is_confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog_context) => AlertDialog(
        title: const Text('Đăng xuất?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog_context, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog_context, true),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );

    if (is_confirmed != true) {
      return;
    }

    await session_service().logout();

    if (context.mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const login_screen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chủ'),
        actions: [
          IconButton(
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: const Center(child: Text('Đăng nhập thành công')),
    );
  }
}
