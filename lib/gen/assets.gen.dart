/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/app_logo.svg
  SvgGenImage get appLogo => const SvgGenImage('assets/icons/app_logo.svg');

  /// File path: assets/icons/arrow_down.svg
  SvgGenImage get arrowDown =>
      const SvgGenImage('assets/icons/arrow_down.svg');

  /// File path: assets/icons/arrow_up.svg
  SvgGenImage get arrowUp => const SvgGenImage('assets/icons/arrow_up.svg');

  /// File path: assets/icons/drag_handle.svg
  SvgGenImage get dragHandle =>
      const SvgGenImage('assets/icons/drag_handle.svg');

  /// List of all assets
  List<SvgGenImage> get values => [appLogo, arrowDown, arrowUp, dragHandle];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/empty_watchlist.svg
  SvgGenImage get emptyWatchlist =>
      const SvgGenImage('assets/images/empty_watchlist.svg');

  /// List of all assets
  List<SvgGenImage> get values => [emptyWatchlist];
}

class Assets {
  Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class SvgGenImage {
  const SvgGenImage(this._assetName);

  final String _assetName;

  String get path => _assetName;

  SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    SvgTheme? theme,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @Deprecated('Use colorFilter instead') Color? color,
    @Deprecated('Use colorFilter instead') BlendMode colorBlendMode =
        BlendMode.srcIn,
    @Deprecated('Use width and height instead') Size? size,
  }) {
    return SvgPicture.asset(
      _assetName,
      key: key,
      matchTextDirection: matchTextDirection,
      bundle: bundle,
      package: package,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      theme: theme,
      colorFilter: colorFilter,
      clipBehavior: clipBehavior,
    );
  }

  String toString() => _assetName;
}
