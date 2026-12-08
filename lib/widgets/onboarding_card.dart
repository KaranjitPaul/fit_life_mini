import 'package:fit_life_mini/models/onboarding_model.dart';
import 'package:flutter/material.dart';

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({super.key, required this.model});

  final OnboardingModel model;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsetsGeometry.all(32),
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(model.icon, size: 160, color: colors.primary),

          SizedBox(height: 24),

          Text(
            textAlign: .center,
            model.title,
            style: textTheme.displayMedium!.copyWith(fontWeight: .bold),
          ),

          SizedBox(height: 16),

          Text(
            textAlign: .center,
            model.subtitle,
            style: textTheme.headlineSmall!.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
