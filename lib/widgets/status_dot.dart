import 'package:flutter/material.dart';

class StatusDot extends StatelessWidget {
  final String status;

  const StatusDot({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status) {
      case 'active':
        color = const Color(0xFF6EBA7E);
        break;
      case 'on_leave':
        color = const Color(0xFFF59E0B);
        break;
      default:
        color = const Color(0xFFB0A8A0);
    }
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}