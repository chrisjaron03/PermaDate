import 'package:flutter/material.dart';
import 'dart:async';

class ExpireTimer extends StatefulWidget {
  final DateTime expiresAt;

  const ExpireTimer({Key? key, required this.expiresAt}) : super(key: key);

  @override
  _ExpireTimerState createState() => _ExpireTimerState();
}

class _ExpireTimerState extends State<ExpireTimer> {
  late Timer _timer;
  Duration _timeLeft = Duration.zero;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    if (widget.expiresAt.isAfter(now)) {
      setState(() {
        _timeLeft = widget.expiresAt.difference(now);
      });
    } else {
      setState(() {
        _timeLeft = Duration.zero;
      });
      _timer.cancel();
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_timeLeft == Duration.zero) {
      return Text("Expired", style: TextStyle(color: Colors.red));
    }

    String hours = _timeLeft.inHours.toString().padLeft(2, '0');
    String minutes = (_timeLeft.inMinutes % 60).toString().padLeft(2, '0');
    String seconds = (_timeLeft.inSeconds % 60).toString().padLeft(2, '0');

    return Text("\$hours:\$minutes:\$seconds", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold));
  }
}
