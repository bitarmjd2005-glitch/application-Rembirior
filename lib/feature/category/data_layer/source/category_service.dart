import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/category/data_layer/module/category_class.dart';

class CategoryService {
  Dio dio = Dio();
  Future<List<CategoryClass>> getCategory({String? nameCategory}) async {
    try{
    final response = await dio.get(
      '${Baseurl.base_url}/categories',
      queryParameters: {
        if (nameCategory != null && nameCategory.isNotEmpty) 'name': nameCategory,
      },
    );
    return CategoryClass.fromJsonList(response.data['data']);}
    on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }
  

  Future<List<SubCategoryClass>> getSubCategory({
    
    String? name,//name of sub 
    String? id,//id of cat
  }) async {
    try{
    final response = await dio.get(
      '${Baseurl.base_url}/sub-categories',
      queryParameters: {
        if (name != null && name.isNotEmpty) 'name': name,
        if (id != null && id.isNotEmpty) 'category_ids[0]': id,
        // if (idd != null && idd.isNotEmpty) 'name': idd,
        
      },
    );
    return SubCategoryClass.fromJsonList(response.data['data']);}on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }
  }
  Future<List<SubCategoryClass>> getSubCategoryy({
    String ?id,

  }) async {
    try{
    final response = await dio.get(
      '${Baseurl.base_url}/sub-categories',
      queryParameters: {
        
        if (id != null && id.isNotEmpty) 'category_ids[0]': id,
        
      },
    );
    return SubCategoryClass.fromJsonList(response.data['data']);
  }
  on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw 'unexpected error :$e';
    }}
}
