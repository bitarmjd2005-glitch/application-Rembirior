import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/feature/city_state/data_layer/module/city_state_class.dart';

class CityStateService {
  Dio dio = Dio();
  Future<List<City>> getcity({String? state_id}) async {
    try {
      final response = await dio.get(
        '${Baseurl.base_url}/cities',
        queryParameters: {
          if (state_id != null && state_id.isNotEmpty) 'state_id': state_id,
        },
      );
      if (response.statusCode == 200) {
        return City.fromjsonlist(response.data['data']);
      } else {
        return [];
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw 'connection error , please check your internet';
      }
      throw e.response?.data["message"];
    } catch (e) {
      throw ' unexpected error : $e';
    }
  }

  Future<List<State>> getstate({String? state_name}) async {
    try{
    final response = await dio.get(
      '${Baseurl.base_url}/states',
      queryParameters: {
        if (state_name != null && state_name.isNotEmpty)
          'state_name': state_name,
      },
    );
    if (response.statusCode == 200) {
      return State.fromjsonlist(response.data['data']);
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
    }}
}
