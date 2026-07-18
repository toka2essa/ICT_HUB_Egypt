import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:icthub_task4/Api/products_model.dart';

class ProductsRepository {
  final Dio _dio;
  final String baseUrl;

  ProductsRepository({
    required this.baseUrl,
    Dio? dio,
  }) : _dio = dio ?? Dio();

  Future<products_model> getProducts({
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _dio.get(
        '$baseUrl/products',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
        },
        options: Options(
          headers: {
            'Accept': 'application/json',
          },
        ),
      );

      dynamic responseData = response.data;
      if (responseData is String) {
        responseData = jsonDecode(responseData);
      }

      return products_model.fromJson(
        Map<String, dynamic>.from(responseData),
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?.toString() ?? 'Failed to get products',
      );
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }
}
