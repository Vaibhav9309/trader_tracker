import 'package:equatable/equatable.dart';

/// Pure domain entity — no framework dependencies.
class StockEntity extends Equatable {
  final String id;
  final String symbol;
  final String companyName;
  final String exchange;
  final double currentPrice;
  final double changeAmount;
  final double changePercent;
  final bool isPositive;
  final int watchlistPosition;

  const StockEntity({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.exchange,
    required this.currentPrice,
    required this.changeAmount,
    required this.changePercent,
    required this.isPositive,
    required this.watchlistPosition,
  });

  StockEntity copyWith({
    String? id,
    String? symbol,
    String? companyName,
    String? exchange,
    double? currentPrice,
    double? changeAmount,
    double? changePercent,
    bool? isPositive,
    int? watchlistPosition,
  }) {
    return StockEntity(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      exchange: exchange ?? this.exchange,
      currentPrice: currentPrice ?? this.currentPrice,
      changeAmount: changeAmount ?? this.changeAmount,
      changePercent: changePercent ?? this.changePercent,
      isPositive: isPositive ?? this.isPositive,
      watchlistPosition: watchlistPosition ?? this.watchlistPosition,
    );
  }

  @override
  List<Object> get props => [id, symbol, watchlistPosition];
}
