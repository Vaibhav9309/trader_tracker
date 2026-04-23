import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/router/app_router.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/market_header_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/watchlist_tab_bar_widget.dart';
import '../widgets/stock_list_tile_widget.dart';
import '../widgets/bottom_nav_bar_widget.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WatchlistBloc>(
      create: (_) => sl<WatchlistBloc>()..add(const LoadWatchlistEvent()),
      child: const _WatchlistScaffold(),
    );
  }
}

// ── Root scaffold with bottom nav state ──────────────────────────────────────

class _WatchlistScaffold extends StatefulWidget {
  const _WatchlistScaffold();

  @override
  State<_WatchlistScaffold> createState() => _WatchlistScaffoldState();
}

class _WatchlistScaffoldState extends State<_WatchlistScaffold> {
  int _currentIndex = 0;

  void _onNavTap(int index) {
    if (index != _currentIndex) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          _WatchlistTab(),
          _EmptyTab(icon: Icons.shopping_cart_outlined, label: AppStrings.navOrders),
          _EmptyTab(icon: Icons.bolt_outlined, label: AppStrings.navGtt),
          _EmptyTab(icon: Icons.work_outline, label: AppStrings.navPortfolio),
          _EmptyTab(icon: Icons.account_balance_wallet_outlined, label: AppStrings.navFunds),
          _EmptyTab(icon: Icons.person_outline, label: AppStrings.navProfile),
        ],
      ),
      bottomNavigationBar: BottomNavBarWidget(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

// ── Empty placeholder tab ─────────────────────────────────────────────────────

class _EmptyTab extends StatelessWidget {
  final IconData icon;
  final String label;

  const _EmptyTab({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColors.textMuted),
            const SizedBox(height: AppDimensions.paddingM),
            Text(
              label,
              style: AppTextStyles.headingMedium.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: AppDimensions.paddingS),
            const Text(
              'Coming soon',
              style: AppTextStyles.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Watchlist tab ─────────────────────────────────────────────────────────────

class _WatchlistTab extends StatelessWidget {
  const _WatchlistTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // ── Market indices header ────────────────────────────────────
          const MarketHeaderWidget(),
          const Divider(height: 1, thickness: 1, color: AppColors.divider),

          // ── Search bar ───────────────────────────────────────────────
          const SearchBarWidget(),
          const Divider(height: 1, thickness: 1, color: AppColors.divider),

          // ── Watchlist tabs ───────────────────────────────────────────
          const WatchlistTabBarWidget(),
          const Divider(height: 1, thickness: 1, color: AppColors.divider),

          // ── Sort by + edit ───────────────────────────────────────────
          _SortByRow(
            onEditTap: () => Navigator.of(context).pushNamed(
              AppRouter.editWatchlist,
              arguments: context.read<WatchlistBloc>(),
            ),
          ),

          // ── Stock list ───────────────────────────────────────────────
          const Expanded(child: _StockListBody()),
        ],
      ),
    );
  }
}

// ── Sort by row ───────────────────────────────────────────────────────────────

class _SortByRow extends StatelessWidget {
  final VoidCallback onEditTap;

  const _SortByRow({required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingM,
        vertical: AppDimensions.paddingS,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              height: AppDimensions.sortButtonHeight,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingM,
              ),
              decoration: BoxDecoration(
                color: AppColors.sortButtonBg,
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.tune, size: AppDimensions.iconM, color: AppColors.sortButtonText),
                  SizedBox(width: AppDimensions.paddingXS),
                  Text(AppStrings.sortBy, style: AppTextStyles.sortButton),
                ],
              ),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onEditTap,
            child: const Padding(
              padding: EdgeInsets.all(AppDimensions.paddingS),
              child: Icon(
                Icons.edit_outlined,
                size: AppDimensions.iconL,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stock list body ───────────────────────────────────────────────────────────

class _StockListBody extends StatelessWidget {
  const _StockListBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        return switch (state) {
          WatchlistInitial() => const _LoadingView(),
          WatchlistLoading() => const _LoadingView(),
          WatchlistLoaded(:final filteredStocks, :final searchQuery) =>
            filteredStocks.isEmpty
                ? _EmptyView(isSearch: searchQuery.isNotEmpty)
                : _AnimatedStockList(stocks: filteredStocks),
          WatchlistError(:final message) => _ErrorView(
              message: message,
              onRetry: () =>
                  context.read<WatchlistBloc>().add(const LoadWatchlistEvent()),
            ),
          _ => const _LoadingView(),
        };
      },
    );
  }
}

// ── Animated stock list ───────────────────────────────────────────────────────

class _AnimatedStockList extends StatelessWidget {
  final List<dynamic> stocks;

  const _AnimatedStockList({required this.stocks});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: stocks.length,
      separatorBuilder: (_, __) => const Divider(
        height: 1,
        thickness: 0.8,
        color: AppColors.divider,
        indent: AppDimensions.paddingM,
        endIndent: AppDimensions.paddingM,
      ),
      itemBuilder: (context, index) {
        return _AnimatedTile(
          key: ValueKey(stocks[index].id),
          index: index,
          child: StockListTileWidget(stock: stocks[index]),
        );
      },
    );
  }
}

/// Staggered fade+slide animation for each tile on first build.
class _AnimatedTile extends StatefulWidget {
  final int index;
  final Widget child;

  const _AnimatedTile({super.key, required this.index, required this.child});

  @override
  State<_AnimatedTile> createState() => _AnimatedTileState();
}

class _AnimatedTileState extends State<_AnimatedTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

    // Stagger by index — max 400ms total delay
    final delay = Duration(milliseconds: (widget.index * 40).clamp(0, 400));
    Future.delayed(delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ── Loading ───────────────────────────────────────────────────────────────────

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.textPrimary, strokeWidth: 2),
    );
  }
}

// ── Empty ─────────────────────────────────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  final bool isSearch;

  const _EmptyView({this.isSearch = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSearch ? Icons.search_off : Icons.bookmark_border,
            size: 56,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppDimensions.paddingM),
          Text(
            isSearch ? 'No results found' : AppStrings.emptyWatchlistTitle,
            style: AppTextStyles.headingMedium,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            isSearch
                ? 'Try a different symbol or company name'
                : AppStrings.emptyWatchlistSubtitle,
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── Error ─────────────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, color: AppColors.loss, size: 48),
            const SizedBox(height: AppDimensions.paddingM),
            const Text(AppStrings.errorTitle, style: AppTextStyles.headingMedium),
            const SizedBox(height: AppDimensions.paddingS),
            Text(message, style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
            const SizedBox(height: AppDimensions.paddingL),
            OutlinedButton(
              onPressed: onRetry,
              child: const Text(AppStrings.retryButton),
            ),
          ],
        ),
      ),
    );
  }
}
