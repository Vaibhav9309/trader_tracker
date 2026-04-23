import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

/// Watchlist tab selector — Watchlist 1 (active), Watchlist 5, Watchlist 6.
final class WatchlistTabBarWidget extends StatelessWidget {
  const WatchlistTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: AppDimensions.tabBarHeight,
      child: Row(
        children: [
          _Tab(label: AppStrings.watchlist1, isActive: true),
          _Tab(label: AppStrings.watchlist5, isActive: false),
          _Tab(label: AppStrings.watchlist6, isActive: false),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final bool isActive;

  const _Tab({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingM,
            vertical: AppDimensions.paddingS,
          ),
          child: Text(
            label,
            style: isActive ? AppTextStyles.tabActive : AppTextStyles.tabInactive,
          ),
        ),
        // Active indicator
        if (isActive)
          Container(
            height: 2.5,
            width: _estimateTextWidth(label),
            color: AppColors.tabIndicator,
          )
        else
          const SizedBox(height: 2.5),
      ],
    );
  }

  /// Rough text width estimate for the underline indicator.
  double _estimateTextWidth(String text) => text.length * 8.5;
}
