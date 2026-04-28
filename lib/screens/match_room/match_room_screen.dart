import 'package:flutter/material.dart';

class MatchRoomScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Matches"), backgroundColor: Colors.black),
      body: Center(child: Text("Match List Goes Here", style: TextStyle(color: Colors.white))),
    );
  }
}
