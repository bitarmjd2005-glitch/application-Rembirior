import 'package:dio/dio.dart';
import 'package:final_project_tamkeen/core/const/baseurl.dart';
import 'package:final_project_tamkeen/core/rout.dart';
import 'package:final_project_tamkeen/feature/navigat/data_layer/module/offer_class.dart';
import 'package:final_project_tamkeen/feature/navigat/presentaion_layer/screen/offerlist.dart';

class OfferService {
  final Dio dio = Dio();
  Future<List<OfferClass>> getoffer({String ?name}) async {
    try{
    final Response response = await dio.get(
      '${Baseurl.base_url}/offers',
     queryParameters: {if(name!=null&& name.isNotEmpty)'name':name}
    );
    if (response.statusCode == 200) {
      return OfferClass.fromJsonList(response.data['data']);
    }
    return [];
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
