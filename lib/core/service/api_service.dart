import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../app_export.dart' hide Response;

class ApiClient{
  final Dio dio;

  ApiClient({required this.dio});

  Future<Either<Failure, Response>> get({
    required String url,
  }) async {
    try {
      debugPrint("GET: $url");

      final response = await dio.get(url);

      debugPrint("GET: $url : Status Code: ${response.statusCode} : Response: ${response.data}");
      return Right(response);
    } catch (e) {

      debugPrint("GET: $url : Error: ${e.toString()}");
      return Left(Failure(message: 'Something went wrong'));
    }
  }
}


class Failure {
  final String message;
  final int? code;

  Failure({required this.message, this.code});
}