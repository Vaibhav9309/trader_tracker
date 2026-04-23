import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../domain/entities/stock_entity.dart';
import '../../domain/usecases/get_watchlist_usecase.dart';
import '../../domain/usecases/reorder_stock_usecase.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

final class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistUseCase getWatchlistUseCase;
  final ReorderStockUseCase reorderStockUseCase;

  static const String _tag = 'WatchlistBloc';

  WatchlistBloc({
    required this.getWatchlistUseCase,
    required this.reorderStockUseCase,
  }) : super(const WatchlistInitial()) {
    on<LoadWatchlistEvent>(_onLoadWatchlist);
    on<ReorderStockEvent>(_onReorderStock);
    on<DeleteStockEvent>(_onDeleteStock);
    on<SearchStocksEvent>(_onSearchStocks);
  }

  Future<void> _onLoadWatchlist(
    LoadWatchlistEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    AppLogger.info('LoadWatchlistEvent received', tag: _tag);
    emit(const WatchlistLoading());

    final result = getWatchlistUseCase();
    result.fold(
      (failure) {
        AppLogger.error('Load failed: ${failure.message}', tag: _tag);
        emit(WatchlistError(failure.message));
      },
      (stocks) {
        AppLogger.info('Loaded ${stocks.length} stocks', tag: _tag);
        emit(WatchlistLoaded(stocks));
      },
    );
  }

  Future<void> _onReorderStock(
    ReorderStockEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoaded) return;

    final current = state as WatchlistLoaded;
    AppLogger.info(
      'ReorderStockEvent: ${event.oldIndex} → ${event.newIndex}',
      tag: _tag,
    );

    final result = reorderStockUseCase(
      stocks: current.stocks,
      oldIndex: event.oldIndex,
      newIndex: event.newIndex,
    );

    result.fold(
      (failure) {
        AppLogger.error('Reorder failed: ${failure.message}', tag: _tag);
        emit(WatchlistError(failure.message));
      },
      (stocks) {
        AppLogger.info('Reorder success', tag: _tag);
        // Preserve search query after reorder
        emit(WatchlistLoaded(stocks).copyWithSearch(current.searchQuery));
      },
    );
  }

  Future<void> _onDeleteStock(
    DeleteStockEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoaded) return;

    final current = state as WatchlistLoaded;
    AppLogger.info('DeleteStockEvent: id=${event.stockId}', tag: _tag);

    final updated = current.stocks
        .where((s) => s.id != event.stockId)
        .toList()
        .asMap()
        .entries
        .map((e) => e.value.copyWith(watchlistPosition: e.key))
        .toList();

    emit(WatchlistLoaded(updated).copyWithSearch(current.searchQuery));
  }

  Future<void> _onSearchStocks(
    SearchStocksEvent event,
    Emitter<WatchlistState> emit,
  ) async {
    if (state is! WatchlistLoaded) return;

    final current = state as WatchlistLoaded;
    AppLogger.info('SearchStocksEvent: query="${event.query}"', tag: _tag);
    emit(current.copyWithSearch(event.query));
  }
}
