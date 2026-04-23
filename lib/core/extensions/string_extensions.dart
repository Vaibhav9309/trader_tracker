extension StringX on String {
  /// Returns initials from a symbol string (max 2 chars).
  String get initials {
    final parts = trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return length >= 2 ? substring(0, 2).toUpperCase() : toUpperCase();
  }

  /// Consistent color index from string hash.
  int get colorIndex {
    int hash = 0;
    for (final rune in runes) {
      hash = (hash * 31 + rune) & 0x7FFFFFFF;
    }
    return hash;
  }
}
