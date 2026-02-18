import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/provider/data_layer/module/providers_class.dart';

class ProviderService {
  Dio dio = Dio();
  Future<List<ProvidersClass>> getproviderss({String? name,int ?category_id}) async {
    try{
    final response = await dio.get(
      '${Baseurl.base_url}/service-providers',
      queryParameters: {if (name != null && name.isNotEmpty) 'name': name,if (category_id != null ) 'category_id': category_id},
    );
    if (response.statusCode == 200) {
      return ProvidersClass.fromjsonlist(response.data['data']);
    } else {
      return [];
    }
  }on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw ' unexpected error : $e';
    }
  
  }
}
