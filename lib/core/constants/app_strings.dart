/// All UI strings — no hardcoded strings in widgets.
abstract final class AppStrings {
  // App
  static const String appName = 'Trade Tracker';

  // Market indices
  static const String sensex = 'SENSEX 18TH SEP 8...';
  static const String sensexExchange = 'BSE';
  static const String niftyBank = 'NIFTY BANK';

  // Search
  static const String searchHint = 'Search for instruments';

  // Watchlist tabs
  static const String watchlist1 = 'Watchlist 1';
  static const String watchlist5 = 'Watchlist 5';
  static const String watchlist6 = 'Watchlist 6';

  // Sort
  static const String sortBy = 'Sort by';

  // Edit screen
  static const String editWatchlistTitle = 'Edit Watchlist 1';
  static const String watchlistName = 'Watchlist 1';
  static const String editOtherWatchlists = 'Edit other watchlists';
  static const String saveWatchlist = 'Save Watchlist';

  // Bottom nav
  static const String navWatchlist = 'Watchlist';
  static const String navOrders = 'Orders';
  static const String navGtt = 'GTT+';
  static const String navPortfolio = 'Portfolio';
  static const String navFunds = 'Funds';
  static const String navProfile = 'Profile';

  // Empty state
  static const String emptyWatchlistTitle = 'No stocks yet';
  static const String emptyWatchlistSubtitle =
      'Add stocks to your watchlist to track them here.';

  // Error state
  static const String errorTitle = 'Something went wrong';
  static const String retryButton = 'Retry';

  // Failures
  static const String cacheFailureMessage =
      'Failed to load watchlist data. Please try again.';
  static const String unexpectedFailureMessage =
      'An unexpected error occurred.';

  // Accessibility
  static const String dragHandleLabel = 'Drag to reorder';
  static const String deleteStockLabel = 'Remove from watchlist';
}
