import 'package:flutter/material.dart';
import 'package:flutter_application_8/providers/Auth_Provider.dart';
import 'package:flutter_application_8/providers/Product_Provider.dart';
import 'package:flutter_application_8/screens/HomeScreen.dart';
import 'package:flutter_application_8/screens/LoginScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (BuildContext context) => AuthProvider(),
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) => ProductProvider(),
        ),
      ],

      child: MaterialApp(home: HomeScreen(), debugShowCheckedModeBanner: false),
    );
  }
}
