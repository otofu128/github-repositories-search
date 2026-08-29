import 'package:dio/dio.dart';
import 'package:github_repositories_search/shared/infrastructure/network/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_provider.g.dart';

/// Dioインスタンスのプロバイダー。
@Riverpod(keepAlive: true)
Dio dio(Ref ref) => DioClient.setup();
