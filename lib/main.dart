import 'package:flutter/material.dart';
import 'package:route_session1/home_screen.dart';
import 'package:route_session1/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //  home: HomeScreen(),
      // home: LoginScreen(),
      initialRoute: LoginScreen.routeName,
      // TODO we can represent first screen with " / "
      routes: {
        LoginScreen.routeName: (context) => LoginScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
      },
    );
  }
}
