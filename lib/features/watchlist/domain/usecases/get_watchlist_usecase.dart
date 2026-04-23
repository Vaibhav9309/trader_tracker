import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/stock_entity.dart';
import '../repositories/watchlist_repository.dart';

/// Fetches the full watchlist ordered by [StockEntity.watchlistPosition].
final class GetWatchlistUseCase {
  final WatchlistRepository repository;
  const GetWatchlistUseCase(this.repository);

  Either<Failure, List<StockEntity>> call() {
    return repository.getWatchlist();
  }
}
