import 'package:youtube_music/core/network/Api_Endpoint.dart';
import 'package:youtube_music/core/network/Dio_Client.dart';
import 'package:youtube_music/data/data_module/Mix.dart';
import 'package:youtube_music/data/data_module/filterMix.dart';

class filterMix {
  final dio = Dio_Private_Client().dio;

  Future<List<Filtermix>> get_filterMix() async {
    final response = await dio.get(Api_Endpoint.filter_mix);
    final List result = response.data;
    return result
        .map(
          (filterMix) => Filtermix.fromJson(filterMix),
        )
        .toList();
  }
  Future<List<Filtermix>> get_findFilterMix(String mix) async {
    final response = await dio.get(Api_Endpoint.find_filter_mix(mix));
    final List result = response.data;
    return result
        .map(
          (filterMix) => Filtermix.fromJson(filterMix),
        )
        .toList();
  }

  // if needed
  Future<Mix> retrieve_Mix(int index)async{
    final response = await dio.get(Api_Endpoint.ret_mix(index));
    return Mix.fromJson(response.data);
  }
}
