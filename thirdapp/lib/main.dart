import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.indigo,
        appBar: AppBar(
          title: Text('Same image'),
          centerTitle: true,
          backgroundColor: Color(0xFF1A237E),
          foregroundColor: Colors.white,
        ),
        body: ImagePage(),
      ),
    ),
  );
}

class ImagePage extends StatefulWidget {
  const ImagePage({super.key});

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
  int image1 = 1;
  int image2 = 1;
  String message = "Please try again";

  void changeImages() {
    setState(() {
      image1 = Random().nextInt(9) + 1;
      image2 = Random().nextInt(9) + 1;

      message = (image1 == image2) ? "Successful 🎉" : "Please try again";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // AnimatedSwitcher للكلمة
        AnimatedSwitcher(
          duration: Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: Text(
            message,
            key: ValueKey<String>(message), // مهم لتغيير النص
            style: TextStyle(
              fontSize: 30,
              fontFamily: 'Roboto',
              color: Colors.white,
            ),
          ),
        ),

        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: changeImages,
                style: TextButton.styleFrom(padding: EdgeInsets.all(20)),
                child: Image.asset('images/image-$image1.png'),
              ),
            ),

            Expanded(
              child: TextButton(
                onPressed: changeImages,
                style: TextButton.styleFrom(padding: EdgeInsets.all(20)),
                child: Image.asset('images/image-$image2.png'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
