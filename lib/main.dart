import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magic 8 Ball',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          backgroundColor: Colors.blue.shade900,
          foregroundColor: Colors.white,
          title: const Text('Hỏi điều gì đi'),
          centerTitle: true,
        ),
        body: const BallPage(),
      ),
    );
  }
}

const int kBallCount = 5;

class BallPage extends StatefulWidget {
  const BallPage({super.key});

  @override
  State<BallPage> createState() => _BallPageState();
}

class _BallPageState extends State<BallPage> {
  final Random _random = Random();

  int ballNumber = 1;

  void askBall() {
    setState(() {
      ballNumber = _random.nextInt(kBallCount) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: TextButton(
          onPressed: askBall,
          style: TextButton.styleFrom(shape: const CircleBorder()),
          child: Image.asset(
            'assets/ball$ballNumber.png',
            key: const ValueKey('ball'),
          ),
        ),
      ),
    );
  }
}
