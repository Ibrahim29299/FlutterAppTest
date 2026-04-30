import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  MyWidget({super.key});

  final AudioPlayer player = AudioPlayer();
  final AudioCache cache = AudioCache(prefix: 'assets/');

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("My music"),
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontFamily: 'Noto',
            color: Colors.black,
            fontSize: 20.0,
          ),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              await player.play(AssetSource('elissa1.mp3'));
            },
            child: Text("My Music"),
          ),
        ),
      ),
    );
  }
}
