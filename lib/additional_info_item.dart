import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdditionalInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String x;
  const AdditionalInfoItem({super.key, required this.icon, required this.label, required this.x});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32,),
        const SizedBox(height: 8,),
        Text(label),
        const SizedBox(height: 8,),
        Text(x, style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
      ],
    );
  }
}