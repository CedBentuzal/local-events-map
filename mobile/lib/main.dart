import 'package:flutter/material.dart';

import 'screens/login_screen.dart';

void main() {
  runApp(const BeaconApp());
}

class BeaconApp extends StatelessWidget {
  const BeaconApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beacon',
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
      theme: ThemeData(fontFamily: 'Quicksand'),
    );
  }
}
