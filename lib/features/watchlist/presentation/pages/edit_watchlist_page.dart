import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/edit_stock_tile_widget.dart';

/// Edit Watchlist screen — drag to reorder, delete stocks.
/// BLoC is provided by the router via [BlocProvider.value].
class EditWatchlistPage extends StatelessWidget {
  const EditWatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _EditWatchlistView();
  }
}

class _EditWatchlistView extends StatelessWidget {
  const _EditWatchlistView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.appBarBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          AppStrings.editWatchlistTitle,
          style: AppTextStyles.editTitle,
        ),
        centerTitle: true,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: AppColors.divider),
        ),
      ),
      body: const Column(
        children: [
          // ── Watchlist name row ───────────────────────────────────────
          _WatchlistNameRow(),
          Divider(height: 1, thickness: 1, color: AppColors.divider),

          // ── Reorderable stock list ───────────────────────────────────
          Expanded(child: _EditStockList()),

          // ── Bottom buttons ───────────────────────────────────────────
          _BottomButtons(),
        ],
      ),
    );
  }
}

// ── Watchlist name row ────────────────────────────────────────────────────────

class _WatchlistNameRow extends StatelessWidget {
  const _WatchlistNameRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingM,
      ),
      child: Row(
        children: [
          Text(AppStrings.watchlistName, style: AppTextStyles.editWatchlistName),
          Spacer(),
          Icon(Icons.edit_outlined, size: AppDimensions.iconM, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

// ── Reorderable stock list ────────────────────────────────────────────────────

class _EditStockList extends StatelessWidget {
  const _EditStockList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is! WatchlistLoaded) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.textPrimary,
              strokeWidth: 2,
            ),
          );
        }

        final stocks = state.stocks;

        return ReorderableListView.builder(
          // ── Smooth swap keys ──────────────────────────────────────────
          // shrinkWrap must be false so the list fills the Expanded space
          // and Flutter can animate items sliding into their new positions.
          padding: EdgeInsets.zero,
          itemCount: stocks.length,
          buildDefaultDragHandles: false,
          // Use the default physics so momentum is preserved during drag
          physics: const ClampingScrollPhysics(),
          proxyDecorator: _proxyDecorator,
          onReorder: (oldIndex, newIndex) {
            // Provide haptic feedback on drop
            HapticFeedback.lightImpact();
            context.read<WatchlistBloc>().add(
                  ReorderStockEvent(
                    oldIndex: oldIndex,
                    newIndex: newIndex,
                  ),
                );
          },
          itemBuilder: (context, index) {
            final stock = stocks[index];
            return EditStockTileWidget(
              key: ValueKey(stock.id),
              stock: stock,
              index: index,
              onDelete: () {
                HapticFeedback.selectionClick();
                context.read<WatchlistBloc>().add(
                      DeleteStockEvent(stockId: stock.id),
                    );
              },
            );
          },
        );
      },
    );
  }

  /// Lifted, slightly scaled ghost tile shown while dragging.
  Widget _proxyDecorator(Widget child, int index, Animation<double> animation) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        // Smooth scale: 1.0 → 1.025
        final scale = Tween<double>(begin: 1.0, end: 1.025).evaluate(
          CurvedAnimation(parent: animation, curve: Curves.easeOut),
        );
        // Elevation: 0 → 10
        final elevation = Tween<double>(begin: 0, end: 10).evaluate(
          CurvedAnimation(parent: animation, curve: Curves.easeOut),
        );
        return Transform.scale(
          scale: scale,
          child: Material(
            elevation: elevation,
            color: AppColors.background,
            shadowColor: AppColors.dragShadow,
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

// ── Bottom buttons ────────────────────────────────────────────────────────────

class _BottomButtons extends StatelessWidget {
  const _BottomButtons();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.fromLTRB(
        AppDimensions.paddingM,
        AppDimensions.paddingS,
        AppDimensions.paddingM,
        AppDimensions.paddingM,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Edit other watchlists — outlined
          SizedBox(
            width: double.infinity,
            height: 52,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.editOtherBorder, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                backgroundColor: AppColors.background,
              ),
              child: const Text(
                AppStrings.editOtherWatchlists,
                style: AppTextStyles.editOtherButton,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          // Save Watchlist — filled black
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.saveButton,
                foregroundColor: AppColors.background,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
              ),
              child: const Text(
                AppStrings.saveWatchlist,
                style: AppTextStyles.saveButton,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
