import 'dart:ffi';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/auth/data_layer/module/profile_class.dart';
import 'package:final_project_tamkeen/feature/auth/presenation_layer/screen/verify_forgetpass.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart' hide Response, MultipartFile, FormData;
import 'package:get_storage/get_storage.dart';
class AuthService {

  final box = GetStorage();
  Dio dio = Dio();
  final String token = GetStorage().read('token') ?? '';

  /////////    LOGOUT
  Future<bool> logout() async {
    try {
      Response response = await dio.delete(
        '${Baseurl.base_url}/auth/logout',

        options: Options(
          headers: {
            'Accept': 'application/json',
            'Authorization': 'Bearer ${box.read('token')}',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        box.remove('token');
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet ';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  /////////////REGISTER
  /////////////SIGN IN
  Future<bool> register({
    required String first_name,
    required String last_name,
    required String phone,
    required String password,
    required String password_confirmation,
    required int city_id,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/register',
        data: {
          'first_name': first_name,
          'last_name': last_name,
          'phone': phone,
          'password': password,
          'password_confirmation': password_confirmation,
          'city_id': city_id,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        box.write("token", response.data["data"]["token"]);

        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet ';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  /////////////////OTP
  Future<bool> otp({
    required String phone,
    required String code,
    required int for_verifiy_account,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/verify-code',
        data: {
          'phone': phone,
          'code': code,
          'for_verifiy_account': for_verifiy_account,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'onnection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  ///////////////////           LOGIN
  Future<bool> login({required String phone, required String password}) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/login',
        data: {'phone': phone, 'password': password},
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.data['data']['token']);
        box.write("token", response.data["data"]["token"]);
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  ///////////////////////  GET PROFILE
  Future<ProfileClass> getprofile() async {
    try{
    Response response = await dio.get(
      '${Baseurl.base_url}/auth/profile',
      options: Options(
        headers: {
          'Authorization': 'Bearer ${box.read('token')}',
          'Accept': 'application/json',
        },
      ),
    );
    if (response.statusCode == 200) {
      return ProfileClass.fromjson(response.data['data']);
    } else {
      throw Exception('failed to load profile');
    }}on DioException  catch(e){
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  /////////////////////FORGET PASSWORD
  Future<bool> forget_password({required String phone}) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/forget-password',
        data: {'phone': phone},
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error : $e';
    }
  }

  //////////////////////////VERIFY PASS
  Future<bool> VerifyForgetpass_({
    required String phone,
    required String code,
    required int for_verifiy_account,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/verify-code',
        data: {
          'phone': phone,
          'code': code,
          'for_verifiy_account': for_verifiy_account,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'onnection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  ///////////RESET PASS
  Future<bool> resetpass({
    required String phone,
    required String code,
    required String password,
    required String password_confirmation,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/reset-password',
        data: {
          'phone': phone,
          'code': code,
          "password": password,
          'password_confirmation': password_confirmation,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  //////////////////////CHANG PASS
  Future<bool> changPass({
    required String old_password,
    required String new_password,
    required String new_password_confirmation,
  }) async {
    try {
      Response response = await dio.post(
        '${Baseurl.base_url}/auth/change-password',
        data: {
          'old_password': old_password,
          'new_password': new_password,
          'new_password_confirmation': new_password_confirmation,
        },
        options: Options(headers: {'Accept': 'application/json'}),
      );
      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }

  ///////////////////////   EDIT PROFIL
  Future<bool> editProfile({
  required String first_name,
  required String last_name,
  required int city_id,
  File? image,
}) async {

  Map<String, dynamic> body = {
    "first_name": first_name,
    "last_name": last_name,
    "city_id": city_id,
  };

  if (image != null) {
    body["image"] = await MultipartFile.fromFile(
      image.path,
      filename: image.path.split('/').last,
    );
  }

  FormData formData = FormData.fromMap(body);

  try {
    Response response = await dio.post(
      '${Baseurl.base_url}/auth/update-profile',
      data: formData,
      options: Options(
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${box.read('token')}',
        },
      ),
    );

    return response.statusCode == 200;

  } on DioException catch (e) {
    throw e.response?.data?["message"] ?? "Network error";
  }
}


  
}
