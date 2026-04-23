import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralised text styles — no hardcoded values in widgets.
abstract final class AppTextStyles {
  // Market header
  static const TextStyle marketIndexName = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle marketIndexValue = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle marketIndexChange = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  // Search
  static const TextStyle searchHint = TextStyle(
    fontSize: 15,
    color: AppColors.searchHint,
    fontWeight: FontWeight.w400,
  );

  // Watchlist tabs
  static const TextStyle tabActive = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static const TextStyle tabInactive = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textTab,
  );

  // Sort button
  static const TextStyle sortButton = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.sortButtonText,
  );

  // Stock tile — watchlist view
  static const TextStyle stockSymbol = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0.1,
  );

  static const TextStyle stockExchange = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  static const TextStyle stockPrice = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle stockChange = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
  );

  // Bottom nav
  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.navBarSelected,
  );

  static const TextStyle navLabelUnselected = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.navBarUnselected,
  );

  // Edit screen
  static const TextStyle editTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle editWatchlistName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle editStockName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.editStockText,
  );

  static const TextStyle editOtherButton = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle saveButton = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.background,
  );

  // Error / empty
  static const TextStyle headingMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
}
