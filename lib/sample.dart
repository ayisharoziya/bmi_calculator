import 'package:flutter/material.dart';

class Sample extends StatelessWidget {
  const Sample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
        gradient: LinearGradient(colors:[const Color.fromARGB(255, 255, 255, 255),Colors.blueAccent,Colors.purple],begin: Alignment.bottomRight,end: Alignment.topLeft),
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(12)),
          ),
        ),
      ),
    );
  }
}
