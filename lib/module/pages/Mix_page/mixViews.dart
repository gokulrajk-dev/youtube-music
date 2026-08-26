import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_music/core/action/action_context.dart';
import 'package:youtube_music/module/pages/Mix_page/mixController.dart';
import 'package:youtube_music/module/pages/home/controllers/all_song_controller.dart';
import 'package:youtube_music/services/helper_code/helper_code.dart';

import '../../../../widgets/songListView.dart';
import '../../../route/app_route.dart';
import '../globle_bottom_sheet/globle_bottom_sheet_views.dart';
import '../like_page/like_views.dart';
import '../main_home_page/main_home_page_controller.dart';

class Mix_Views extends GetView<MixController> {
  final get_current_song song = Get.find<get_current_song>();

  Mix_Views({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            onPressed: () {
              helper_code.helper();
            },
            icon: const Icon(
              CupertinoIcons.back,
              color: Colors.white,
            )),
      ),
      body: Obx(() {
        final mixsong = controller.findmix.value;
        final songsOnly = mixsong?.song ?? [];
        if (controller.is_loading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (controller.error.value.isNotEmpty) {
          return Center(
            child: Text(controller.error.value),
          );
        }
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 18.0),
              child: Center(
                child: Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: mixsong!.image == null
                              ? const AssetImage('assets/_joker1.png')
                              : NetworkImage(mixsong.image ?? ""),
                          fit: BoxFit.cover)),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  mixsong.name ?? 'unknown',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 7,
                ),
                Text(
                  mixsong.description ?? 'unknown',
                  style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 18.0,bottom: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Like_Views.rowicon(
                      const Icon(
                        CupertinoIcons.arrow_down_to_line,
                        color: Colors.white,
                      ),
                      () {},
                      Colors.white.withOpacity(0.2)),
                  Like_Views.rowicon(
                      const Icon(
                        Icons.save,
                        color: Colors.white,
                      ),
                      () {},
                      Colors.white.withOpacity(0.2)),
                  Like_Views.rowicon(
                      const Icon(
                        Icons.play_arrow,
                        color: Colors.black,
                        size: 50,
                      ), () {
                    song.autoSongType(songsOnly, 0);
                    Get.toNamed(App_route.full_screen_media_player_page);
                  }, Colors.white),
                  Like_Views.rowicon(
                      const Icon(
                        CupertinoIcons.arrow_turn_up_right,
                        color: Colors.white,
                      ),
                      () {},
                      Colors.white.withOpacity(0.2)),
                  Like_Views.rowicon(
                      const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                      ), () {
                    Get.bottomSheet(
                      elevation: 5,
                      DraggableScrollableSheet(builder: (BuildContext context,
                          ScrollController scrollController) {
                        return ContextBottomSheet(
                            controllers: scrollController,
                            context: ActionContext(
                                entityType: EntityType.mix,
                                entity: mixsong,
                                page: PageContext.album,
                                isOwner: false,
                                isSaved: false));
                      }),
                      isScrollControlled: true,
                    );
                  }, Colors.white.withOpacity(0.2)),
                ],
              ),
            ),
            SongListViews(
              songs: songsOnly,
              typeOfcontext: PageContext.playlist,
              onTap: (selectedSong) {
                final index = songsOnly.indexOf(selectedSong);
                song.autoSongType(songsOnly, index);
                Get.toNamed(App_route.full_screen_media_player_page);
              },
            ),
          ],
        );
      }),
    );
  }
}
