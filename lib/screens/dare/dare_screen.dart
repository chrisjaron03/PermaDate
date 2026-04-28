import 'package:flutter/material.dart';

class DareScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Send Dare"), backgroundColor: Colors.black),
      body: Center(child: Text("Dare List Goes Here", style: TextStyle(color: Colors.white))),
    );
  }
}
