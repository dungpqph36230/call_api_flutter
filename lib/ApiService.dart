import 'package:call_api_flutter/model_photo.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<Photo>> getPhotos() async {
    final response = await dio.get(
      'https://picsum.photos/v2/list',
    );

    List data = response.data;

    return data
        .map((json) => Photo.fromJson(json))
        .toList();
  }
}