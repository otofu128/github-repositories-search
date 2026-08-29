import 'package:github_repositories_search/shared/error/app_exception.dart';

/// 操作結果を表す sealed クラス。
///
/// 成功時は [Success] に値を、失敗時は [Failure] に [AppException] を格納する。
/// リポジトリ層の戻り値として使用し、throw の代わりに明示的なエラー伝播を提供する。
sealed class Result<T> {
  const Result();

  /// 成功時の値を取得する（失敗時は null）。
  T? get valueOrNull => switch (this) {
    Success(:final value) => value,
    Failure() => null,
  };

  /// 失敗時の例外を取得する（成功時は null）。
  AppException? get exceptionOrNull => switch (this) {
    Success() => null,
    Failure(:final exception) => exception,
  };

  /// 成功かどうか。
  bool get isSuccess => this is Success<T>;

  /// 失敗かどうか。
  bool get isFailure => this is Failure<T>;

  /// 成功時に値を変換する。
  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Success(:final value) => Success(transform(value)),
    Failure(:final exception) => Failure(exception),
  };

  /// 成功時は値を返し、失敗時は例外をスローする。
  ///
  /// [AsyncValue.guard()] 内で使用し、Result の Failure を
  /// Riverpod の AsyncError に変換する。
  T getOrThrow() => switch (this) {
    Success(:final value) => value,
    Failure(:final exception) => throw exception,
  };

  /// パターンマッチで処理する。
  R when<R>({
    required R Function(T value) success,
    required R Function(AppException exception) failure,
  }) => switch (this) {
    Success(:final value) => success(value),
    Failure(:final exception) => failure(exception),
  };
}

/// 成功結果。
final class Success<T> extends Result<T> {
  /// デフォルトコンストラクタ。[value] に成功時の値を格納する。
  const Success(this.value);

  /// 成功時の値。
  final T value;
}

/// 失敗結果。
final class Failure<T> extends Result<T> {
  /// デフォルトコンストラクタ。[exception] に失敗の原因を格納する。
  const Failure(this.exception);

  /// 失敗の原因となった例外。
  final AppException exception;
}
