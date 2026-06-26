import 'package:call_api_flutter/ScreenLogin.dart';
import 'package:call_api_flutter/expanded_flexible.dart';
import 'package:call_api_flutter/new_screen_two.dart';
import 'package:flutter/material.dart';

class NewScreen extends StatefulWidget {
  const NewScreen({super.key});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  int currentIndex = 0;

  List<Widget> pages = [ScreenLogin(), TwoScreen(), ExpandedFlexible(),];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      // Column(
      //   children: [
      //     Container(height: 400, width: 400, color: Colors.red),
      //     Row(
      //       children: [
      //         Container(height: 200, width: 234, color: Colors.indigo),
      //         Column(
      //           children: [
      //             Row(
      //               children: [
      //                 Column(
      //                   children: [
      //                     Container(
      //                       height: 50,
      //                       width: 50,
      //                       color: Colors.green,
      //                       child: Text('1'),
      //                     ),
      //                     Container(height: 50, width: 50, color: Colors.blue),
      //                   ],
      //                 ),
      //                 Container(height: 100, width: 100, color: Colors.brown),
      //               ],
      //             ),
      //             Container(height: 100, width: 150, color: Colors.deepPurple),
      //           ],
      //         ),
      //       ],
      //     ),
      //   ],
      // ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            // icon: IconButton(
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => ScreenLogin()),
            //     );
            //   },
            // ),
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            // icon: IconButton(
            //   onPressed: () {
            //     Navigator.push(context, MaterialPageRoute(builder: (context) => TwoScreen()));
            //   },
            // ),
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            // icon: IconButton(
            //   onPressed: () {
            //     Navigator.push(context, MaterialPageRoute(builder: (context) => ExpandedFlexible()));
            //   },
            // ),
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
        ],
      ),
    );
  }
}
