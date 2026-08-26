
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:youtube_music/module/pages/Mix_page/mixController.dart';

class mix_binding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<MixController>(()=>MixController(),);
  }
}