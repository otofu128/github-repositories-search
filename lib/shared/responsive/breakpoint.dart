import 'dart:ui';

/// 4段階のレスポンシブブレイクポイント。
///
/// 画面の短辺（shortestSide）で判定するため、
/// 画面回転に影響されずデバイスサイズで分類できる。
enum Breakpoint {
  /// ~374px（iPhone SE1等の小型端末）。
  xsmall,

  /// 375~599px（標準スマートフォン）。
  small,

  /// 600~799px（大型スマートフォン・小型タブレット）。
  medium,

  /// 800px~（タブレット）。
  large;

  /// xsmall と small の境界値（px）。
  static const xsmallMaxWidth = 375.0;

  /// small と medium の境界値（px）。
  static const smallMaxWidth = 600.0;

  /// medium と large の境界値（px）。
  static const mediumMaxWidth = 800.0;

  /// 画面サイズからブレイクポイントを判定する。
  static Breakpoint fromSize(Size size) {
    final shortestSide = size.shortestSide;
    if (shortestSide < xsmallMaxWidth) return xsmall;
    if (shortestSide < smallMaxWidth) return small;
    if (shortestSide < mediumMaxWidth) return medium;
    return large;
  }
}
