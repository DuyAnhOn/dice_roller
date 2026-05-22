import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(home: const MyDiceRoller()));
}

class MyDiceRoller extends StatefulWidget {
  const MyDiceRoller({super.key});

  @override
  State<MyDiceRoller> createState() => _MyDiceRollerState();
}

class _MyDiceRollerState extends State<MyDiceRoller> {
  AssetImage one = AssetImage("images/one.jpg");

  List<AssetImage> images = [AssetImage("images/one.jpg"), AssetImage("images/two.jpg"), AssetImage("images/three.jpg"), AssetImage("images/four.jpg"), AssetImage("images/five.jpg"), AssetImage("images/six.jpg"),];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: one),

              SizedBox(height: 20),

              FilledButton(
                onPressed: () {
                  setState(() {
                    one = images[Random().nextInt(images.length)];
                  });
                },
                child: Text("Roll"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
