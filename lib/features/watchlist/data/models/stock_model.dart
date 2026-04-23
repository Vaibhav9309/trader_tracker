import '../../domain/entities/stock_entity.dart';

/// Data model — extends [StockEntity] with serialisation support.
final class StockModel extends StockEntity {
  const StockModel({
    required super.id,
    required super.symbol,
    required super.companyName,
    required super.exchange,
    required super.currentPrice,
    required super.changeAmount,
    required super.changePercent,
    required super.isPositive,
    required super.watchlistPosition,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'] as String,
      symbol: json['symbol'] as String,
      companyName: json['company_name'] as String,
      exchange: json['exchange'] as String,
      currentPrice: (json['current_price'] as num).toDouble(),
      changeAmount: (json['change_amount'] as num).toDouble(),
      changePercent: (json['change_percent'] as num).toDouble(),
      isPositive: json['is_positive'] as bool,
      watchlistPosition: json['watchlist_position'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'company_name': companyName,
      'exchange': exchange,
      'current_price': currentPrice,
      'change_amount': changeAmount,
      'change_percent': changePercent,
      'is_positive': isPositive,
      'watchlist_position': watchlistPosition,
    };
  }

  factory StockModel.fromEntity(StockEntity entity) {
    return StockModel(
      id: entity.id,
      symbol: entity.symbol,
      companyName: entity.companyName,
      exchange: entity.exchange,
      currentPrice: entity.currentPrice,
      changeAmount: entity.changeAmount,
      changePercent: entity.changePercent,
      isPositive: entity.isPositive,
      watchlistPosition: entity.watchlistPosition,
    );
  }
}
