import 'package:get_it/get_it.dart';

import '../../features/watchlist/data/datasources/watchlist_local_datasource.dart';
import '../../features/watchlist/data/repositories/watchlist_repository_impl.dart';
import '../../features/watchlist/domain/repositories/watchlist_repository.dart';
import '../../features/watchlist/domain/usecases/get_watchlist_usecase.dart';
import '../../features/watchlist/domain/usecases/reorder_stock_usecase.dart';
import '../../features/watchlist/presentation/bloc/watchlist_bloc.dart';

final GetIt sl = GetIt.instance;

void initDependencies() {
  // ── BLoC ──────────────────────────────────────────────────────────────────
  sl.registerFactory<WatchlistBloc>(
    () => WatchlistBloc(
      getWatchlistUseCase: sl(),
      reorderStockUseCase: sl(),
    ),
  );

  // ── Use Cases ─────────────────────────────────────────────────────────────
  sl.registerLazySingleton(() => GetWatchlistUseCase(sl()));
  sl.registerLazySingleton(() => ReorderStockUseCase(sl()));

  // ── Repository ────────────────────────────────────────────────────────────
  sl.registerLazySingleton<WatchlistRepository>(
    () => WatchlistRepositoryImpl(localDataSource: sl()),
  );

  // ── Data Sources ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<WatchlistLocalDataSource>(
    () => WatchlistLocalDataSourceImpl(),
  );
}
