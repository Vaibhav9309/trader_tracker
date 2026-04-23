import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/entities/stock_entity.dart';

/// Stock row in the Edit Watchlist screen.
/// IMPORTANT: Must be a single flat widget (no Column wrapper) for
/// ReorderableListView to animate swaps smoothly.
final class EditStockTileWidget extends StatelessWidget {
  final StockEntity stock;
  final int index;
  final VoidCallback onDelete;

  const EditStockTileWidget({
    super.key,
    required this.stock,
    required this.index,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.8),
        ),
      ),
      child: SizedBox(
        height: AppDimensions.editTileHeight,
        child: Row(
          children: [
            // ── Drag handle ──────────────────────────────────────────────
            ReorderableDragStartListener(
              index: index,
              child: const SizedBox(
                width: 52,
                height: double.infinity,
                child: Center(child: _DragHandleIcon()),
              ),
            ),

            // ── Stock name ───────────────────────────────────────────────
            Expanded(
              child: Text(
                stock.symbol,
                style: AppTextStyles.editStockName,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // ── Delete icon ──────────────────────────────────────────────
            Semantics(
              label: AppStrings.deleteStockLabel,
              button: true,
              child: GestureDetector(
                onTap: onDelete,
                behavior: HitTestBehavior.opaque,
                child: const SizedBox(
                  width: 52,
                  height: double.infinity,
                  child: Center(
                    child: Icon(
                      Icons.delete,
                      size: AppDimensions.iconL,
                      color: AppColors.deleteIconColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The ≡ drag handle — three horizontal lines matching reference screenshot.
final class _DragHandleIcon extends StatelessWidget {
  const _DragHandleIcon();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppStrings.dragHandleLabel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Line(),
          const SizedBox(height: 3),
          _Line(),
          const SizedBox(height: 3),
          _Line(),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 2,
      decoration: BoxDecoration(
        color: AppColors.dragHandleColor,
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
