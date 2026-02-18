import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/government/data_layer/module/government_class.dart';

class GovService {
  final Dio dio = Dio();
  Future<List<GovernmentClass>> getGov({String? name}) async {
    try{
    Response response = await dio.get(
      '${Baseurl.base_url}/goverment-entities',queryParameters: {if(name!=null&& name.isNotEmpty)'name':name}
    );
    if (response.statusCode == 200) {
      return GovernmentClass.fromjsonlist(response.data['data']);
    } else {
      return [];
    }}on DioException catch (e) {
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
