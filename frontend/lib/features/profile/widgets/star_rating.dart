import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';

class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.rating, this.size = 18});

  final int rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            rating,
            (_) => Icon(
              Icons.star_rounded,
              size: size,
              color: AppColors.textPrimary,
            ),
          ),
        );
      },
    );
  }
}
