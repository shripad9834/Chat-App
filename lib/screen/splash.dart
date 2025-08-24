import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SpashScreen extends StatelessWidget {
  const SpashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter chat app'),
      ),
      body: Center(child: Text('Loading!!!')),
    );
  }
}
