import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/stock_entity.dart';

/// Contract for watchlist data operations.
abstract interface class WatchlistRepository {
  Either<Failure, List<StockEntity>> getWatchlist();

  Either<Failure, List<StockEntity>> reorderStock({
    required List<StockEntity> stocks,
    required int oldIndex,
    required int newIndex,
  });
}
