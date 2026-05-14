import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MoveableSquare()));

class MoveableSquare extends StatefulWidget {
  const MoveableSquare({super.key});

  @override
  State<MoveableSquare> createState() => _MoveableSquareState();
}

class _MoveableSquareState extends State<MoveableSquare> {
  
  double top = 100;
  double left = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: top,
            left: left,
            child: GestureDetector(
              
              onPanUpdate: (details) {
                setState(() {
                  top += details.delta.dy;
                  left += details.delta.dx;
                });
              },
              child: Container(
                width: 150,
                height: 150,
                color: const Color.fromARGB(255, 2, 64, 115), 
              ),
            ),
          ),
        ],
      ),
    );
  }
}