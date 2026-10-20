import 'package:dio/dio.dart';
import 'package:safini/core/feature_flags/feature_flags.dart';
import 'package:safini/core/utils/constants/api_const.dart';

/// Public, bounded config fetch; no auth refresh or persistent enabled cache.
class FeatureFlagsClient {
  FeatureFlagsClient(this._dio, {this.timeout = const Duration(seconds: 3)});

  factory FeatureFlagsClient.public() =>
      FeatureFlagsClient(Dio(BaseOptions(baseUrl: ApiConst.baseUrl)));

  final Dio _dio;
  final Duration timeout;

  Future<FeatureFlags> fetch() async {
    final cancellation = CancelToken();
    try {
      final response = await _dio
          .get<Object?>(
            ApiConst.featureFlags,
            cancelToken: cancellation,
            options: Options(
              sendTimeout: timeout,
              receiveTimeout: timeout,
              headers: {'Cache-Control': 'no-store'},
            ),
          )
          .timeout(timeout);
      return FeatureFlags.fromJson(response.data);
    } catch (_) {
      return const FeatureFlags();
    } finally {
      cancellation.cancel();
    }
  }
}
