import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  int count = 0;
  static const String routeName = 'counter_screen';

  CounterScreen({super.key});

  @override
  // ignore: no_logic_in_create_state
  State<StatefulWidget> createState() {
    return CounterScreenState();
  }
}

class CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    //new({super.key});

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.red,
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              '${widget.count}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  widget.count++;
                });
              },
              backgroundColor: Colors.grey,
              child: Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
