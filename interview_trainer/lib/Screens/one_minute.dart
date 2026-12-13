import 'package:flutter/material.dart';

class OneMinute extends StatelessWidget {
  const OneMinute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("One-Minute Speak"),
        centerTitle: true,
      ),
      body: Text("Welcome"),
    );
  }
}
