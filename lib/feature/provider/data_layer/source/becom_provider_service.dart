import 'dart:io';

import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';

class BecomProviderService {
  Dio dio = Dio();

  Future<bool> becomProvider({
    required String token,
    required String shopNameAr,
    required String shopNameEn,
    required String descriptionAr,
    required String descriptionEn,
    required int subCategoryId,
    required int cityId,
    required String providerName,
    required String socialValuewhats,
    required String socialValueinsta,
    required String socialValueface,
     File ?image,
  }) async {Map<String, dynamic> body = {
    "provider_name": providerName,
          "shop_name[ar]": shopNameAr,
          "shop_name[en]": shopNameEn,
          "description[ar]": descriptionAr,
          "description[en]": descriptionEn,
          "sub_category_id": subCategoryId,
          "social_links[0][type]": 3,
          "social_links[0][value]": socialValueface,

          "social_links[1][type]": 1,
          "social_links[1][value]":socialValuewhats ,

          "social_links[2][type]": 2,
          "social_links[2][value]": socialValueinsta,
          "city_id": cityId,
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
        '${Baseurl.base_url}/service-providers',
        data: formData,
        options: Options(
          headers: {
            'Accept': 'application/json',
            "Authorization": "Bearer $token",
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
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
}
