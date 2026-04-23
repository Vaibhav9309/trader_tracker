import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/stock_entity.dart';
import '../repositories/watchlist_repository.dart';

/// Reorders a stock from [oldIndex] to [newIndex] in the watchlist.
final class ReorderStockUseCase {
  final WatchlistRepository repository;
  const ReorderStockUseCase(this.repository);

  Either<Failure, List<StockEntity>> call({
    required List<StockEntity> stocks,
    required int oldIndex,
    required int newIndex,
  }) {
    return repository.reorderStock(
      stocks: stocks,
      oldIndex: oldIndex,
      newIndex: newIndex,
    );
  }
}
