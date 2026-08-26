import 'package:get/get.dart';
import 'package:youtube_music/core/base/base_controller.dart';

import '../../../data/data_module/Mix.dart';
import '../../../data/user_respository/filter_mix_respository.dart';

class MixController extends base_controller {

  final filterMix filtercrud = filterMix();

  final findmix = Rxn<Mix>();

  Future<void> retrive_find_mix(int CurrentMixId) async {
    try {
      get_isloading(true);
      noerror();
      findmix.value =
      await filtercrud.retrieve_Mix(CurrentMixId);
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

}