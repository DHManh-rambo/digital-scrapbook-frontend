import 'package:material_ui/material_ui.dart';

import 'features/auth/data/services/session_service.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/views/screens/login_screen.dart';
import 'features/auth/views/widgets/auth_skeleton.dart';
import 'features/home/views/screens/home_screen.dart';

void main() => runApp(const my_app());

class my_app extends StatefulWidget {
  const my_app({super.key});

  @override
  State<my_app> createState() => my_app_state();
}

class my_app_state extends State<my_app> {
  late final Future<bool> session_check = session_service().restore_session();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: build_app_theme(),
      home: FutureBuilder<bool>(
        future: session_check,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const auth_skeleton();
          }
          return snapshot.data == true
              ? const home_screen()
              : const login_screen();
        },
      ),
    );
  }
}
