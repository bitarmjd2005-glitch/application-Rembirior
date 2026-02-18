import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';

class ContactService {
  Dio dio = Dio();Future<bool> contactus({
    required String first_name,
    required String last_name,
    required String message,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/contacts',
        data: {
          'first_name': first_name,
          'last_name': first_name,
          'message': message,
          'phone': phone,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response == 200 || response == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error, please check your internet ';
      }
      throw e.response?.data['message'];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }
}
