import 'package:dartz/dartz.dart';
import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/stock_entity.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/watchlist_local_datasource.dart';

final class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistLocalDataSource localDataSource;
  static const String _tag = 'WatchlistRepository';

  const WatchlistRepositoryImpl({required this.localDataSource});

  @override
  Either<Failure, List<StockEntity>> getWatchlist() {
    return ErrorHandler.handle(() {
      final stocks = localDataSource.getWatchlist();
      final sorted = [...stocks]
        ..sort((a, b) => a.watchlistPosition.compareTo(b.watchlistPosition));
      AppLogger.info('getWatchlist → ${sorted.length} stocks', tag: _tag);
      return sorted;
    });
  }

  @override
  Either<Failure, List<StockEntity>> reorderStock({
    required List<StockEntity> stocks,
    required int oldIndex,
    required int newIndex,
  }) {
    return ErrorHandler.handle(() {
      AppLogger.info(
        'reorderStock: $oldIndex → $newIndex',
        tag: _tag,
      );

      final reordered = [...stocks];

      // Flutter's ReorderableListView passes newIndex AFTER removal,
      // so we adjust here to keep semantics consistent.
      final adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex;

      final item = reordered.removeAt(oldIndex);
      reordered.insert(adjustedNew, item);

      // Re-assign watchlistPosition to reflect new order.
      return reordered
          .asMap()
          .entries
          .map((e) => e.value.copyWith(watchlistPosition: e.key))
          .toList();
    });
  }
}
