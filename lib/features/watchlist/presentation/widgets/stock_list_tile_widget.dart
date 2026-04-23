import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/entities/stock_entity.dart';

/// Stock row in the main watchlist view — matches reference screenshot exactly.
final class StockListTileWidget extends StatelessWidget {
  final StockEntity stock;

  const StockListTileWidget({super.key, required this.stock});

  static final _priceFormatter = NumberFormat('#,##,##0.00');

  @override
  Widget build(BuildContext context) {
    final priceColor = stock.isPositive ? AppColors.gain : AppColors.loss;
    final changeSign = stock.changeAmount >= 0 ? '' : '-';
    final absChange = stock.changeAmount.abs();
    final absPercent = stock.changePercent.abs();

    final priceText = _formatPrice(stock.currentPrice);
    final changeText = stock.changePercent == 0.0 && stock.changeAmount == 0.0
        ? '0.00 0.00%'
        : '$changeSign${_priceFormatter.format(absChange)} '
            '($changeSign${absPercent.toStringAsFixed(2)}%)';

    return SizedBox(
      height: AppDimensions.stockTileHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingM,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Left: symbol + exchange ──────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    stock.symbol,
                    style: AppTextStyles.stockSymbol,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stock.exchange,
                    style: AppTextStyles.stockExchange,
                  ),
                ],
              ),
            ),
            // ── Right: price + change ────────────────────────────────────
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  priceText,
                  style: AppTextStyles.stockPrice.copyWith(color: priceColor),
                ),
                const SizedBox(height: 2),
                Text(
                  changeText,
                  style: AppTextStyles.stockChange.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    // Indian number format for large values (e.g. 1,47,625.00)
    if (price >= 1000) {
      return _priceFormatter.format(price);
    }
    return price.toStringAsFixed(2);
  }
}
