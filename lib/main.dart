import 'package:flutter/material.dart';
import 'package:vel_ora/routes.dart';
import 'package:vel_ora/screens/splash/splash_screen.dart';
import 'core/constant/constants.dart';
import 'core/theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: theme(),
      initialRoute: SplashScreen.routeName,
      routes: routes,
    );
  }
}