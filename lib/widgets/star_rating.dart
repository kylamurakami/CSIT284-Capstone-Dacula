import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  const StarRating({
    super.key,
    required this.rating,
    this.size = 20,
    this.onChanged,
  });

  final double rating;
  final double size;
  final ValueChanged<int>? onChanged;

  static const Color _starColor = Color(0xFFE9B949);

  IconData _iconFor(int index) {
    if (rating >= index + 1) {
      return Icons.star_rounded;
    }

    if (rating >= index + 0.5) {
      return Icons.star_half_rounded;
    }

    return Icons.star_outline_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (index) {
          final icon = Icon(
            _iconFor(index),
            size: size,
            color: _starColor,
          );

          // Read-only stars
          if (onChanged == null) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 2,
              ),
              child: icon,
            );
          }

          // Selectable stars
          return IconButton(
            onPressed: () {
              onChanged!(index + 1);
            },
            icon: icon,
            padding: const EdgeInsets.all(4),
            constraints: const BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
            tooltip:
                '${index + 1} star${index == 0 ? '' : 's'}',
          );
        }),
      ),
    );
  }
}