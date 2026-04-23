import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

/// Top market indices bar — SENSEX and NIFTY BANK.
final class MarketHeaderWidget extends StatelessWidget {
  const MarketHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDimensions.marketHeaderHeight,
      child: Row(
        children: [
          // SENSEX
          const Expanded(
            child: _IndexTile(
              name: AppStrings.sensex,
              exchange: AppStrings.sensexExchange,
              value: '1,225.55',
              change: '144.50 (13.3...',
              isPositive: true,
            ),
          ),
          // Vertical divider
          Container(
            width: 1,
            height: AppDimensions.marketHeaderHeight * 0.6,
            color: AppColors.divider,
          ),
          // NIFTY BANK
          const Expanded(
            child: _IndexTile(
              name: AppStrings.niftyBank,
              exchange: '',
              value: '54,173.40',
              change: '-13.50 (-0.02...',
              isPositive: false,
              showArrow: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _IndexTile extends StatelessWidget {
  final String name;
  final String exchange;
  final String value;
  final String change;
  final bool isPositive;
  final bool showArrow;

  const _IndexTile({
    required this.name,
    required this.exchange,
    required this.value,
    required this.change,
    required this.isPositive,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    final changeColor = isPositive ? AppColors.gain : AppColors.loss;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Name row
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: AppTextStyles.marketIndexName,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (exchange.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(
                  exchange,
                  style: AppTextStyles.marketIndexName.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                  ),
                ),
              ],
              if (showArrow) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          // Value + change row
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: AppTextStyles.marketIndexValue,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  change,
                  style: AppTextStyles.marketIndexChange.copyWith(
                    color: changeColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
