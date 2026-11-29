import 'package:flutter/material.dart';

class ActivityImage extends StatelessWidget {
  const ActivityImage({
    super.key,
    required this.url,
    this.height = 140,
  });

  final String url;
  final double height;

  static const Color maroon = Color(0xFF701C2D);
  static const Color gold = Color(0xFFE9B949);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: maroon,
        border: Border(
          bottom: BorderSide(
            color: gold,
            width: 4,
          ),
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.school_outlined,
          size: 56,
          color: gold,
        ),
      ),
    );
  }
}