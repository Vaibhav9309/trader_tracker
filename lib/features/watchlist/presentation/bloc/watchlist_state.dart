part of 'watchlist_bloc.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();
}

final class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();

  @override
  List<Object> get props => [];
}

final class WatchlistLoading extends WatchlistState {
  const WatchlistLoading();

  @override
  List<Object> get props => [];
}

final class WatchlistLoaded extends WatchlistState {
  /// Full unfiltered list — source of truth.
  final List<StockEntity> stocks;

  /// Filtered list shown in UI (same as [stocks] when query is empty).
  final List<StockEntity> filteredStocks;

  /// Current search query.
  final String searchQuery;

  const WatchlistLoaded(
    this.stocks, {
    List<StockEntity>? filteredStocks,
    this.searchQuery = '',
  }) : filteredStocks = filteredStocks ?? stocks;

  WatchlistLoaded copyWithSearch(String query) {
    final q = query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? stocks
        : stocks
            .where(
              (s) =>
                  s.symbol.toLowerCase().contains(q) ||
                  s.companyName.toLowerCase().contains(q) ||
                  s.exchange.toLowerCase().contains(q),
            )
            .toList();
    return WatchlistLoaded(stocks, filteredStocks: filtered, searchQuery: query);
  }

  @override
  List<Object> get props => [stocks, filteredStocks, searchQuery];
}

final class WatchlistError extends WatchlistState {
  final String message;

  const WatchlistError(this.message);

  @override
  List<Object> get props => [message];
}
