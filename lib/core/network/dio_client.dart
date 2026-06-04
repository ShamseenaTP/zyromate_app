import 'package:dio/dio.dart';
import 'package:zyromate_app/core/services/storage_service.dart';

class DioClient {
  static final Dio dio =
      Dio(BaseOptions(baseUrl: "https://test.zyromate.com/api"))
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) async {
              final token = await LocalStorage.getToken();

              if (token != null && token.isNotEmpty) {
                options.headers["Authorization"] = "Bearer $token";
              }
              handler.next(options);
            },
            onError: (error, handler) {
              handler.next(error);
            },
          ),
        );
}
