import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;

  const RatingStars({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    final full = rating.floor();
    final half = (rating - full) >= 0.5;
    final empty = 5 - full - (half ? 1 : 0);

    final stars = <Icon>[
      ...List.generate(full, (_) => Icon(Icons.star_rounded, size: size)),
      if (half) Icon(Icons.star_half_rounded, size: size),
      ...List.generate(empty, (_) => Icon(Icons.star_border_rounded, size: size)),
    ];

    return Row(mainAxisSize: MainAxisSize.min, children: stars);
  }
}
