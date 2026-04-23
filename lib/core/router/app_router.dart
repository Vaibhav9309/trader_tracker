import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/watchlist/presentation/bloc/watchlist_bloc.dart';
import '../../features/watchlist/presentation/pages/watchlist_page.dart';
import '../../features/watchlist/presentation/pages/edit_watchlist_page.dart';

/// Named route constants and route generation.
abstract final class AppRouter {
  static const String watchlist = '/';
  static const String editWatchlist = '/edit-watchlist';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case watchlist:
        return MaterialPageRoute<void>(
          builder: (_) => const WatchlistPage(),
          settings: settings,
        );
      case editWatchlist:
        // The WatchlistBloc is passed as argument so state is shared.
        final bloc = settings.arguments as WatchlistBloc;
        return MaterialPageRoute<void>(
          builder: (_) => BlocProvider<WatchlistBloc>.value(
            value: bloc,
            child: const EditWatchlistPage(),
          ),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const WatchlistPage(),
          settings: settings,
        );
    }
  }
}
