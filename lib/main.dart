import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socialmedia_app/providers/authProvider.dart';
import 'package:socialmedia_app/providers/getuserProvider.dart';
import 'package:socialmedia_app/providers/postProvider.dart';
import 'package:socialmedia_app/screens/loginscreen.dart';
import 'package:socialmedia_app/screens/postscreen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Authprovider()),
        ChangeNotifierProvider(create: (_) => Postprovider()),
        ChangeNotifierProvider(create: (_) => Getuserprovider())
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Loginscreen());
  }
}
