import 'package:flutter/material.dart';

class AdditionalInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const AdditionalInfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        children: [
          Icon(icon,
            size: 45,
            color: Colors.black12,
          ),
          Text(label,style: TextStyle(
            fontSize: 15,
          ),),
          Text(value,style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),),
        ],
      ),
    );
  }
}