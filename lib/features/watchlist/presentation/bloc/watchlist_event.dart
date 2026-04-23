part of 'watchlist_bloc.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();
}

/// Triggers initial data load.
final class LoadWatchlistEvent extends WatchlistEvent {
  const LoadWatchlistEvent();

  @override
  List<Object> get props => [];
}

/// Dispatched when user drags a stock to a new position.
final class ReorderStockEvent extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderStockEvent({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object> get props => [oldIndex, newIndex];
}

/// Dispatched when user taps delete on a stock in edit mode.
final class DeleteStockEvent extends WatchlistEvent {
  final String stockId;

  const DeleteStockEvent({required this.stockId});

  @override
  List<Object> get props => [stockId];
}

/// Dispatched when user types in the search bar.
final class SearchStocksEvent extends WatchlistEvent {
  final String query;

  const SearchStocksEvent({required this.query});

  @override
  List<Object> get props => [query];
}
