import 'package:flutter/material.dart';

class SectionContent extends StatelessWidget {
  final String text;
  const SectionContent(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        height: 1.4,
      ),
    );
  }
}
