/// アプリ例外の基底クラス。
///
/// 全ての業務例外はこのクラスを継承する。
/// [isRetryable] でリトライ可能かどうかを判定できる。
sealed class AppException implements Exception {
  /// デフォルトコンストラクタ。[message] は必須、[cause] と [stackTrace] は任意。
  const AppException(this.message, {this.cause, this.stackTrace});

  /// エラーメッセージ。
  final String message;

  /// 原因となった元の例外。
  final Object? cause;

  /// 例外発生時のスタックトレース。
  final StackTrace? stackTrace;

  /// リトライ可能な例外かどうか（デフォルト: false）。
  bool get isRetryable => false;

  @override
  String toString() => message;
}

/// HTTP通信エラー（タイムアウト、接続失敗等）。
class NetworkException extends AppException {
  /// デフォルトコンストラクタ。
  const NetworkException({
    String message = defaultMessage,
    Object? cause,
    StackTrace? stackTrace,
  }) : super(message, cause: cause, stackTrace: stackTrace);

  /// デフォルトエラーメッセージ。
  static const defaultMessage = 'ネットワークエラーが発生しました';

  @override
  bool get isRetryable => true;
}

/// 予期しないエラーのキャッチオール。
class UnknownException extends AppException {
  /// デフォルトコンストラクタ。
  const UnknownException({
    String message = defaultMessage,
    Object? cause,
    StackTrace? stackTrace,
  }) : super(message, cause: cause, stackTrace: stackTrace);

  /// デフォルトエラーメッセージ。
  static const defaultMessage = '予期しないエラーが発生しました';

  @override
  bool get isRetryable => true;
}
