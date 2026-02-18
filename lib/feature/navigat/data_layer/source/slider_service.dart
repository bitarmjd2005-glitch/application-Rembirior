import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/navigat/data_layer/module/slideModal.dart';

class SliderService {
  final Dio dio = Dio();

  Future<List<SliderModel>> getSliders() async {
    try{
    final response = await dio.get('${Baseurl.base_url}/sliders');

    if (response.statusCode == 200) {
      return SliderModel.fromJsonList(response.data['data']);
    } else {
      return [];
    }
  }
  on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw ' unexpected error : $e';
    }}
}
