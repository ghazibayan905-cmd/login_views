import 'package:app_1/auth/sign_in.dart';
import 'package:app_1/views/pages/home_page/home.dart';
import 'package:app_1/views/pages/home_page/homepage.dart';
import 'package:app_1/views/pages/home_page/welcome.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(),
      home: Directionality(textDirection: TextDirection.ltr, child: Home()),
    );
  }
}
