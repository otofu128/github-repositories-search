import 'package:flutter/material.dart';

import 'package:github_repositories_search/shared/responsive/breakpoint.dart';

/// レスポンシブデザインの統合アクセスポイント。
///
class Responsive {
  const Responsive._({
    required this.breakpoint,
    required this.orientation,
  });

  /// [BuildContext] から画面サイズと向きを取得して [Responsive] インスタンスを生成する。
  factory Responsive.of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bp = Breakpoint.fromSize(size);
    final orientation = MediaQuery.orientationOf(context);

    return Responsive._(
      breakpoint: bp,
      orientation: orientation,
    );
  }

  /// 現在のブレイクポイント。
  final Breakpoint breakpoint;

  /// 現在の画面向き。
  final Orientation orientation;

  /// 横向きかどうか。
  bool get isLandscape => orientation == Orientation.landscape;

  /// 縦向きかどうか。
  bool get isPortrait => orientation == Orientation.portrait;

  /// xsmall ブレイクポイントかどうか。
  bool get isXSmall => breakpoint == Breakpoint.xsmall;

  /// small ブレイクポイントかどうか。
  bool get isSmall => breakpoint == Breakpoint.small;

  /// medium ブレイクポイントかどうか。
  bool get isMedium => breakpoint == Breakpoint.medium;

  /// large ブレイクポイントかどうか。
  bool get isLarge => breakpoint == Breakpoint.large;
}
