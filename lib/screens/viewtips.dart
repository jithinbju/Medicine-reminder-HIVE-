import 'package:flutter/material.dart';

class HealthTipsScreen extends StatelessWidget {
  final List<String> healthTips =  [
    "Drink at least 8 glasses of water daily 💧",
    "Take short walks every hour 🚶",
    "Eat more fruits and vegetables 🍎",
    "Get 7–8 hours of sleep 😴",
    "Limit sugar intake 🍭",
    
  ];

   HealthTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title:  Text(
          "Health Tips",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.green,
      ),
      body: ListView.builder(
        padding:  EdgeInsets.all(16),
        itemCount: healthTips.length,
        itemBuilder: (context, index) {
          return Container(
            margin:  EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset:  Offset(0, 3),
                ),
              ],
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.green.shade50,
                child: Icon(
                  Icons.local_hospital,
                  color: Colors.green.shade600,
                ),
              ),
              title: Text(
                healthTips[index],
                style:  TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  height: 1.3,
                ),
              ),
              contentPadding:  EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          );
        },
      ),
    );
  }
}
