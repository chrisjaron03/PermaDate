import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Profile"), backgroundColor: Colors.black),
      body: Center(child: Text("Profile Settings Here", style: TextStyle(color: Colors.white))),
    );
  }
}
