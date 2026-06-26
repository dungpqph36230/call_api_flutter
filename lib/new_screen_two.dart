
import 'package:flutter/material.dart';

class TwoScreen extends StatefulWidget {
  const TwoScreen({super.key});

  @override
  State<TwoScreen> createState() => _TwoScreenState();
}

class _TwoScreenState extends State<TwoScreen> {

  int _numberOne = 4;
  int _numberTwo = 2;
  int _total = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('a: $_numberOne'),
            Text('b: $_numberTwo'),
            Text('Tổng: $_total'),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _total = _numberOne + _numberTwo;
                  _total = _numberOne + _numberTwo;
                });
              },
              child: Text('Total'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _total = 0;
                });
              },
              child: Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
