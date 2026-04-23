import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/logger.dart';
import '../models/stock_model.dart';

abstract interface class WatchlistLocalDataSource {
  List<StockModel> getWatchlist();
}

final class WatchlistLocalDataSourceImpl implements WatchlistLocalDataSource {
  static const String _tag = 'WatchlistLocalDataSource';

  /// Seed data matching the reference screenshots exactly.
  static const List<Map<String, dynamic>> _seedData = [
    {
      'id': '1',
      'symbol': 'RELIANCE',
      'company_name': 'Reliance Industries Ltd.',
      'exchange': 'NSE | EQ',
      'current_price': 1374.10,
      'change_amount': -4.40,
      'change_percent': -0.32,
      'is_positive': false,
      'watchlist_position': 0,
    },
    {
      'id': '2',
      'symbol': 'HDFCBANK',
      'company_name': 'HDFC Bank Limited',
      'exchange': 'NSE | EQ',
      'current_price': 966.95,
      'change_amount': 0.95,
      'change_percent': 0.10,
      'is_positive': true,
      'watchlist_position': 1,
    },
    {
      'id': '3',
      'symbol': 'ASIANPAINT',
      'company_name': 'Asian Paints Limited',
      'exchange': 'NSE | EQ',
      'current_price': 2537.40,
      'change_amount': 6.60,
      'change_percent': 0.26,
      'is_positive': true,
      'watchlist_position': 2,
    },
    {
      'id': '4',
      'symbol': 'NIFTY IT',
      'company_name': 'Nifty IT Index',
      'exchange': 'IDX',
      'current_price': 35185.65,
      'change_amount': 875.21,
      'change_percent': 2.55,
      'is_positive': true,
      'watchlist_position': 3,
    },
    {
      'id': '5',
      'symbol': 'RELIANCE SEP 1880 CE',
      'company_name': 'Reliance Sep 1880 CE',
      'exchange': 'NSE | Monthly',
      'current_price': 0.00,
      'change_amount': 0.00,
      'change_percent': 0.00,
      'is_positive': true,
      'watchlist_position': 4,
    },
    {
      'id': '6',
      'symbol': 'RELIANCE SEP 1370 PE',
      'company_name': 'Reliance Sep 1370 PE',
      'exchange': 'NSE | Monthly',
      'current_price': 19.20,
      'change_amount': 1.00,
      'change_percent': 5.49,
      'is_positive': true,
      'watchlist_position': 5,
    },
    {
      'id': '7',
      'symbol': 'MRF',
      'company_name': 'MRF Limited',
      'exchange': 'NSE | EQ',
      'current_price': 147625.00,
      'change_amount': 550.00,
      'change_percent': 0.37,
      'is_positive': true,
      'watchlist_position': 6,
    },
    {
      'id': '8',
      'symbol': 'MRF',
      'company_name': 'MRF Limited',
      'exchange': 'BSE | EQ',
      'current_price': 147439.45,
      'change_amount': 463.80,
      'change_percent': 0.32,
      'is_positive': true,
      'watchlist_position': 7,
    },
  ];

  @override
  List<StockModel> getWatchlist() {
    try {
      AppLogger.info('Loading watchlist from local datasource', tag: _tag);
      final stocks = _seedData.map((json) => StockModel.fromJson(json)).toList();
      AppLogger.info('Loaded ${stocks.length} stocks', tag: _tag);
      return stocks;
    } catch (e, st) {
      AppLogger.error('Failed to load watchlist', error: e, stackTrace: st, tag: _tag);
      throw const CacheException('Failed to load watchlist data.');
    }
  }
}
