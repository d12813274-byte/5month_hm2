import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> setupServiceLocator() async => getIt.init();

@module
abstract class AppModule {
  @singleton
  Dio dio() {
    return Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }
}