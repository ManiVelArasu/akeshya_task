import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';

Widget messageBubble(Map<String, dynamic> msg) {
  if (msg["image"] != null) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(msg["image"]),
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),

          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(16),
            ),
          ),

          if ((msg["text"] ?? "").isNotEmpty)
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: Text(
                msg["text"],
                style: const TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.blueAccent,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      msg["text"],
      style: const TextStyle(color: Colors.white),
    ),
  );
}
