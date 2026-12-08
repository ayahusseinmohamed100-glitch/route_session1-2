import 'package:flutter/material.dart';
import 'package:route_session1/calculator/calculator_screen.dart';
import 'package:route_session1/counter_screen.dart';
import 'package:route_session1/home_screen.dart';
import 'package:route_session1/login_screen.dart';
import 'package:route_session1/xo/first_screen_play.dart';
import 'package:route_session1/xo/game_bording_screen.dart';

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
      initialRoute: GameBordingScreen.routeName,
      // TODO we can represent first screen with " / "
      routes: {
        LoginScreen.routeName: (context) => LoginScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
        CounterScreen.routeName: (context) => CounterScreen(),
        CalculatorScreen.routeName: (context) => CalculatorScreen(),
        GameBordingScreen.routeName: (context) => GameBordingScreen(),
        FirstScreenPlay.routeName: (context) => FirstScreenPlay(),
      },
    );
  }
}
