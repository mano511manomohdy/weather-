import 'package:dio/dio.dart';

class DioHelper {
  static final dio = Dio();

  static Future<Map> dioGet(
    String url, [
    Map<String, dynamic>? parameters,
    int code = 200,
  ]) async {
    try {
      Response res = await dio.get(url, queryParameters: parameters);
      if (res.statusCode == code) {
        return res.data;
      } else {
        return {"error_message": "request failed"};
      }
    } catch (e) {
      return {"error_message": "something went wrong"};
    }
  }
}
