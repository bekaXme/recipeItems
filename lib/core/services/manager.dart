import 'package:dio/dio.dart';

final Dio request = Dio(
  BaseOptions(
    baseUrl: 'http://192.168.0.108:8888/api/v1/',
    connectTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 10),
  ),
);