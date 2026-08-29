import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Dioの初期設定を行うファクトリクラス。
///
/// 接続・受信タイムアウトを設定し、デバッグ用のログインターセプターを追加する。
class DioClient {
  /// 接続・受信タイムアウト。
  static const _defaultTimeout = Duration(seconds: 30);

  /// 設定済みの [Dio] インスタンスを生成する。
  static Dio setup() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: _defaultTimeout,
        receiveTimeout: _defaultTimeout,
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(),
      );
    }

    return dio;
  }
}
