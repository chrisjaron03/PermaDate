import 'package:flutter/material.dart';

class HonestyRing extends StatelessWidget {
  final String colorName;
  final Widget child;

  const HonestyRing({Key? key, required this.colorName, required this.child}) : super(key: key);

  Color _getColor() {
    switch (colorName.toLowerCase()) {
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'red':
        return Colors.red;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _getColor(),
          width: 4.0,
        ),
      ),
      child: ClipOval(child: child),
    );
  }
}
