import 'package:flutter/material.dart';

/// All app colors — light trading theme matching 021 Trade reference UI.
abstract final class AppColors {
  // Backgrounds
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF5F5F5);
  static const Color divider = Color(0xFFE8E8E8);

  // Accent
  static const Color gain = Color(0xFF1B8A3E); // green for gains
  static const Color loss = Color(0xFFCC0000); // red for losses

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF888888);
  static const Color textMuted = Color(0xFFAAAAAA);
  static const Color textTab = Color(0xFFBBBBBB);

  // AppBar / Nav
  static const Color appBarBackground = Color(0xFFFFFFFF);
  static const Color navBarBackground = Color(0xFFFFFFFF);
  static const Color navBarSelected = Color(0xFF1A1A1A);
  static const Color navBarUnselected = Color(0xFFAAAAAA);

  // Buttons
  static const Color saveButton = Color(0xFF1A1A1A);
  static const Color editOtherBorder = Color(0xFFCCCCCC);

  // Sort button
  static const Color sortButtonBg = Color(0xFFF0F0F0);
  static const Color sortButtonText = Color(0xFF1A1A1A);

  // Market header
  static const Color headerBorder = Color(0xFFE0E0E0);

  // Edit screen
  static const Color dragHandleColor = Color(0xFF555555);
  static const Color deleteIconColor = Color(0xFF1A1A1A);
  static const Color editStockText = Color(0xFF888888);

  // Tab indicator
  static const Color tabIndicator = Color(0xFF1A1A1A);

  // Search
  static const Color searchBorder = Color(0xFFE0E0E0);
  static const Color searchHint = Color(0xFFAAAAAA);
  static const Color searchIcon = Color(0xFFAAAAAA);

  // Shadow for drag
  static const Color dragShadow = Color(0x22000000);
}
