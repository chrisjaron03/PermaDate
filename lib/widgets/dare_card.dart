import 'package:flutter/material.dart';

class DareCard extends StatelessWidget {
  final String dareText;
  final VoidCallback onSend;

  const DareCard({Key? key, required this.dareText, required this.onSend}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black87,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                dareText,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            IconButton(
              icon: Icon(Icons.send, color: Colors.orangeAccent),
              onPressed: onSend,
            )
          ],
        ),
      ),
    );
  }
}
