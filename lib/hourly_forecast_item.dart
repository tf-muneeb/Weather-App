import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget {
  final String t;
  final IconData icon;
  final String value;
  const HourlyForecastItem({super.key, required this.t, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Container(
        width: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(t , style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold), maxLines: 1,overflow: TextOverflow.ellipsis,),
            const SizedBox(height: 8,),
            Icon(icon, size: 32,),
            const SizedBox(height: 8,),
            Text(value),
          ],
        ),
      ),
    );
  }
}