import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

   StatusCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.green.shade100, Colors.green.shade300]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.green.shade800, size: 26),
           SizedBox(height: 6),
          Text(value, style:  TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title, style:  TextStyle(color: Colors.black54, fontSize: 14)),
        ],
      ),
    );
  }
}
