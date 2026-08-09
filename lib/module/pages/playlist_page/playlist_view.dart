import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_music/core/action/action_context.dart';
import 'package:youtube_music/module/pages/home/controllers/all_song_controller.dart';
import 'package:youtube_music/module/pages/home/controllers/user_data_controller.dart';
import 'package:youtube_music/module/pages/playlist_page/playlist_controller.dart';
import 'package:youtube_music/services/helper_code/helper_code.dart';

import '../../../../widgets/songListView.dart';
import '../../../route/app_route.dart';
import '../globle_bottom_sheet/globle_bottom_sheet_views.dart';
import '../library/library_views.dart';
import '../like_page/like_views.dart';
import '../main_home_page/main_home_page_controller.dart';

class Playlist_Views extends GetView<Playlist_Controller> {
  final get_current_song song = Get.find<get_current_song>();
  final user_details_controller user = Get.find<user_details_controller>();

  final TextEditingController playname = TextEditingController();

  final TextEditingController description = TextEditingController();

  Playlist_Views({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            onPressed: () {
              helper_code.helper();
              if (controller.isEditing.value)
                controller.isEditing.value = false;
            },
            icon: const Icon(
              CupertinoIcons.back,
              color: Colors.white,
            )),
        actions: [
          Obx(
            () => controller.isEditing.value
                ? IconButton(
                    onPressed: () {
                      if (playname.text.isNotEmpty) {
                        controller.update_Playlist_details(
                            controller.user_playlist_song.value!.id,
                            playname.text,
                            description.text,
                            controller.isPublic.value);
                        controller.isEditOrNot();
                      }
                    },
                    icon: Icon(
                      Icons.save,
                      color:
                          playname.text.isNotEmpty ? Colors.white : Colors.grey,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Obx(() {
        final playlistSong = controller.user_playlist_song.value;
        final userdetails = user.user.value;
        final songsOnly = playlistSong?.songs ?? [];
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
            Center(
              child: Stack(
                children: [
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                            image: playlistSong!.playlistcoverimage == null
                                ? const AssetImage('assets/_joker1.png')
                                : NetworkImage(
                                    playlistSong.playlistcoverimage ?? ""),
                            fit: BoxFit.cover)),
                  ),
                  Positioned(
                      right: 15,
                      bottom: 15,
                      child: GestureDetector(
                        onTap: () {
                          Get.bottomSheet(
                            isDismissible: false,
                            DraggableScrollableSheet(
                              builder: (context, scrollController) {
                                return Scaffold(
                                  backgroundColor: Colors.black,
                                  body: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        newPlaylist(
                                          Icons.photo,
                                          'Choose form Library',
                                          () async {
                                            Get.back();
                                            await controller.imagePicker("gallery");
                                          },
                                        ),
                                        newPlaylist(
                                          CupertinoIcons.camera,
                                          'Take photo',
                                          () async {
                                            Get.back();
                                            await controller.imagePicker("camera");
                                          },
                                        ),
                                        newPlaylist(
                                          CupertinoIcons.delete,
                                          'Remove custom image',
                                          () {
                                            Get.back();
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: Colors.white),
                          child: Center(
                            child: Icon(
                              Icons.edit_outlined,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            AnimatedSwitcher(
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: child,
                );
              },
              duration: Duration(milliseconds: 500),
              child: controller.isEditing.value
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Container(
                        key: const ValueKey("editing"),
                        height: MediaQuery.sizeOf(context).height * 0.2,
                        width: MediaQuery.sizeOf(context).width * 0.625,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextField(
                              autocorrect: true,
                              autofocus: true,
                              cursorColor: Colors.white,
                              controller: playname,
                              style: const TextStyle(
                                color: Colors.white, // input text color
                                fontSize: 16,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Title',
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                ),
                                filled: true,
                                fillColor: Colors.black,
                              ),
                            ),
                            const Spacer(),
                            TextField(
                              autocorrect: true,
                              controller: description,
                              cursorColor: Colors.white,
                              style: const TextStyle(
                                color: Colors.white, // input text color
                                fontSize: 16,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Description',
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                ),
                                filled: true,
                                fillColor: Colors.black,
                              ),
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                Obx(() => Checkbox(
                                      value: controller.isPublic.value,
                                      onChanged: (value) {
                                        controller.ispubliced(value!);
                                      },
                                      autofocus: true,
                                      activeColor: Colors.white,
                                      checkColor: Colors.black,
                                    )),
                                const Text(
                                  'Public',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  : Padding(
                      key: const ValueKey("normal"),
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            playlistSong.playlistName ?? 'unknown',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                App_route.profile_page,
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  backgroundImage: userdetails!.photoUrl == null
                                      ? const AssetImage('assets/img.png')
                                      : NetworkImage(
                                          userdetails.photoUrl,
                                          scale: 1,
                                        ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  userdetails.userName,
                                  style: const TextStyle(color: Colors.white),
                                )
                              ],
                            ),
                          ),
                          // todo binding to add the playlist view
                          Padding(
                              padding:
                                  const EdgeInsets.only(top: 10, bottom: 10),
                              child: Text(
                                playlistSong.isPublic == false
                                    ? 'Private'
                                    : 'Public',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 13),
                              )),
                          Row(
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
                                    Icons.edit_outlined,
                                    color: Colors.white,
                                  ), () {
                                controller.isEditOrNot();
                                playname.text = playlistSong.playlistName!;
                                description.text = playlistSong.description!;
                              }, Colors.white.withOpacity(0.2)),
                              Like_Views.rowicon(
                                  const Icon(
                                    Icons.play_arrow,
                                    color: Colors.black,
                                    size: 50,
                                  ), () {
                                song.autoSongType(songsOnly, 0);
                                Get.toNamed(
                                    App_route.full_screen_media_player_page);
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
                                  DraggableScrollableSheet(builder:
                                      (BuildContext context,
                                          ScrollController scrollController) {
                                    return ContextBottomSheet(
                                        controllers: scrollController,
                                        context: ActionContext(
                                            entityType: EntityType.playlist,
                                            entity: playlistSong,
                                            page: PageContext.playlist,
                                            isOwner: false,
                                            isSaved: false));
                                  }),
                                  isScrollControlled: true,
                                );
                              }, Colors.white.withOpacity(0.2)),
                            ],
                          ),
                        ],
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 18.0),
              child: ListTile(
                // todo add the song in the playlist
                onTap: () {
                  final mainPage = Get.find<Main_Home_Page_Controller>();
                  final naviId =
                      NavHelper.getNavId(mainPage.current_index.value);
                  Get.toNamed(App_route.search_page, id: naviId);
                },
                leading: Container(
                  width: 65,
                  height: 100,
                  color: Colors.white.withOpacity(0.2),
                  child: const Icon(
                    CupertinoIcons.add,
                    color: Colors.white,
                  ),
                ),
                title: const Text(
                  'Add a Song',
                  style: TextStyle(color: Colors.white),
                ),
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
