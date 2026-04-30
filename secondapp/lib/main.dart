import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.cyan,
        body: SafeArea(
          child: Center(
            // Center everything in the screen
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 100.0,
                  backgroundImage: AssetImage('images/sl2026.jpg'),
                ),

                Text(
                  "Mercedes Benz",
                  style: TextStyle(
                    fontSize: 30.0,
                    fontFamily: 'Iosevka', // your font
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "Sl 2026",
                  style: TextStyle(
                    fontSize: 25.0,
                    fontFamily: 'Iosevka2',
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                Container(
                  color: Colors.white,
                  width: 300.0,
                  height: 40.0,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  margin: EdgeInsets.fromLTRB(0, 25.0, 0, 0),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(
                        Icons.phone,

                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),

                      Text(
                        "71013945",
                        style: TextStyle(
                          fontSize: 20.0,
                          fontFamily: 'Roboto',
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  color: Colors.white,
                  width: 300.0,
                  height: 40.0,
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  margin: EdgeInsets.fromLTRB(0, 25.0, 0, 0),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(
                        Icons.mail,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                      Text(
                        "ibrahimbitar@gmail.com",

                        style: TextStyle(
                          fontSize: 20.0,
                          fontFamily: 'Roboto',
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
