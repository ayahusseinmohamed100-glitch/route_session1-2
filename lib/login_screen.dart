import 'package:flutter/material.dart';
import 'package:route_session1/home_screen.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = 'login_screen';
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 18, 3),
        title: Text(
          'logon',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: ElevatedButton(
          // TODO elevatedbutton is button with background
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 4, 28, 5),
          ),
          onPressed: () {
            //TODO: navigate to home screen
            // Navigator.pushNamed(context, 'home');
            Navigator.of(context).pushNamed(HomeScreen.routeName);
          },
          child: Text(
            'login',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
