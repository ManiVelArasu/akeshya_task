import 'dart:ui';
import 'package:flutter/material.dart';

class PriorityCard extends StatelessWidget {
  const PriorityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 90,
      left: 20,
      right: 20,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white.withOpacity(0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Priority conversation",
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 8),
                Text("Help me plan my weekend marathon",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(
                  "A wise choice—preparation shapes endurance.",
                  style: TextStyle(color: Colors.white60),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}