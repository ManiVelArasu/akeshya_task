import 'package:flutter/material.dart';

class CharacterWidget extends StatelessWidget {
  const CharacterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 130,
      right: 0,
      child: Image.asset(
        "assets/images/wizard.png",
        height: 280,
        fit: BoxFit.contain,
      ),
    );
  }
}