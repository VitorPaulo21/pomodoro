// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CronometroBotao extends StatelessWidget {
  const CronometroBotao({
    super.key,
    required this.text,
    required this.icon,
    required this.onPress,
  });

  final String text;
  final IconData icon;
  final void Function()? onPress;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPress,
      icon: Icon(icon, size: 25),
      label: Text(text, style: TextStyle(fontSize: 25)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        foregroundBuilder: (context, states, child) {
          return FittedBox(child: child);
        },
      ),
    );
  }
}
