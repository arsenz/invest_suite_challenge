import 'package:flutter/material.dart';

class ChipIndicator extends StatelessWidget {
  final String text;
  const ChipIndicator({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
      child: Text(text),
    );
  }
}
