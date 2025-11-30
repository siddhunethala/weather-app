import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget{
  final String label;
  final IconData icon;
  final String value;
  const HourlyForecastItem ({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text(label,style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),),
            const SizedBox(height: 2),
            Icon(
              icon,
              size: 40,
              color: Colors.black12,
            ),
            const SizedBox(height: 2),
            Text(value,style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),),
          ],
        ),
      ),
    );
  }
}