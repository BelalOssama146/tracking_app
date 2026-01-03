// import 'package:dio/dio.dart';
// import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
// import 'package:ecommerce_app/di/di.dart';
// import 'package:injectable/injectable.dart';
// @injectable
// class DioUtils{
//    Dio getInstance(){
//     final options = BaseOptions(
//       baseUrl: 'https://ecommerce.routemisr.com',
//       connectTimeout: Duration(seconds: 5),
//       receiveTimeout: Duration(seconds: 5),
//     );
//     Dio dio = Dio(options);
//     dio.interceptors.add(getIt<AuthInterceptors>());
//     return dio;
//   }
// }
// @injectable
// class AuthInterceptors extends Interceptor{
//   final SharedPreferencesUtils sharedPreferencesUtils;
//   AuthInterceptors(this.sharedPreferencesUtils);
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) async{
//     final token = SharedPreferencesUtils.getData(key: "token");
//     if (token != null && token.isNotEmpty) {
//       options.headers["token"] = token;
//     }
//     print("Request [${options.method}] => Path: ${options.path}, Body: ${options.data}");
//     super.onRequest(options, handler);
//   }
// }