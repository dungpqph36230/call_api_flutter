import 'package:flutter/material.dart';

class ExpandedFlexible extends StatelessWidget {
  const ExpandedFlexible({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.only(right: 20),
              color: Colors.red,
              width: 20,
              height: 100,
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(
                child: Text("abcssa"),
                color: Colors.green,
                height: 100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
