import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 190, 221, 255),
       
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Image.asset('images/linkedIn.png',
                  height: 150,
                  width: 150,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Smart App",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Arial',
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
