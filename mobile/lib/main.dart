import 'package:flutter/material.dart';

import 'core/network/health_service.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final Future<String> _status = HealthService().check();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: FutureBuilder<String>(
            future: _status,
            builder: (context, snapshot) => snapshot.hasData
                ? Text(snapshot.data!, textAlign: TextAlign.center)
                : const CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
}
