import 'package:flutter/material.dart';
import 'package:islamy/Colors/AppColors.dart';

import '../../../core/gen/assets.gen.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      width: 290,
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        spacing: 10,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Al-Anbiya",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.black,
                ),
              ),
              Text(
                "الأنبياء",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.black,
                ),
              ),
              Text(
                "112 Verses  ",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                ),
              ),
            ],
          ),
          Assets.images.mostRecentImg.image(),
        ],
      ),
    );
  }
}
