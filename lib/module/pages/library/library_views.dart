import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_music/module/pages/home/music_home_page.dart';
import 'package:youtube_music/module/pages/library/library_controller.dart';
import 'package:youtube_music/module/pages/playlist_page/new_playlist_create_ui.dart';

import '../../../core/action/action_context.dart';
import '../../../route/app_route.dart';
import '../download/download_views.dart';
import '../globle_bottom_sheet/globle_bottom_sheet_views.dart';
import '../home/controllers/user_data_controller.dart';
import '../like_page/like_controller.dart';
import '../playlist_page/playlist_controller.dart';


Widget newPlaylist(IconData icon, String text, VoidCallback onTap) {
  return ListTile(
    onTap: onTap,
    leading: Icon(
      icon,
      color: Colors.white,
    ),
    title: Text(
      text,
      style: const TextStyle(color: Colors.white),
    ),
  );
}

class Library_Views extends StatefulWidget {
  const Library_Views({super.key});

  @override
  State<Library_Views> createState() => _Library_ViewsState();
}

class _Library_ViewsState extends State<Library_Views> {
  final user_details_controller controller =
      Get.find<user_details_controller>();
  final Library_Controller library_controller = Get.find<Library_Controller>();

  List<String> text = [
    "Playlist",
    'Podcast',
    'Songs',
    'Album',
    'Artist',
  ];
  List<String> textDownload = [
    "Playlist",
    'Album',
    'Artist',
  ];

  final Library_Nest_Page = [const library_body(), Download_Views()];

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            CustomScrollView(
              physics: const NeverScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                    floating: true,
                    backgroundColor: Colors.black,
                    title: GestureDetector(
                      onTap: () {
                        Get.bottomSheet(
                          isDismissible: false,
                          DraggableScrollableSheet(
                            builder: (context, scrollController) {
                              return const showPlaylistBottom();
                            },
                          ),
                        );
                      },
                      child: Obx(
                        () => Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              library_controller.current_page_title.value,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            const Icon(
                              CupertinoIcons.chevron_down,
                              color: Colors.white,
                              size: 13,
                            )
                          ],
                        ),
                      ),
                    ),
                    actions: [
                      IconButton(
                        onPressed: () {
                          Get.toNamed(App_route.history_page, id: 4);
                        },
                        icon: const Icon(
                          Icons.history,
                          color: Colors.white,
                        ),
                        color: Colors.black,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(App_route.profile_page);
                        },
                        child: Obx(() {
                          final user = controller.user.value;
                          return user == null
                              ? const CircleAvatar(
                                  backgroundImage:
                                      AssetImage('assets/_joker1.png'),
                                )
                              : CircleAvatar(
                                  backgroundImage:
                                      NetworkImage(user.photoUrl),
                                );
                        }),
                      )
                    ]),
                SliverPersistentHeader(
                  pinned: true,
                  delegate: pinnedHeaderDelegate(
                      child: AnimatedContainer(
                        duration: const Duration(seconds: 2),
                        color: Colors.black,
                        height: 100,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Obx(
                            () => ListView.builder(
                              itemCount:
                                  library_controller.current_page_title ==
                                          'Library'
                                      ? text.length
                                      : textDownload.length,
                              shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final isLibrary =
                                    library_controller.current_page_title ==
                                        'Library';
                                final page = isLibrary ? text : textDownload;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Chip(
                                    label: Text(
                                      page[index],
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.black,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      height: 50),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 1000,
                    child: Obx(
                      () => IndexedStack(
                        sizing: StackFit.loose,
                        index: library_controller.current_library_index.value,
                        children: Library_Nest_Page,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Obx(
              () => library_controller.current_library_index.value == 0
                  ? Positioned(
                      bottom: 180,
                      right: 20,
                      child: FloatingActionButton(
                        backgroundColor: Colors.white,
                        shape: const CircleBorder(),
                        onPressed: () {
                          Get.bottomSheet(
                            isDismissible: false,
                            DraggableScrollableSheet(
                              builder: (context, scrollController) {
                                return Scaffold(
                                  backgroundColor: Colors.black,
                                  body: SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        ListTile(
                                          title: const Text(
                                            'New',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          trailing: IconButton(
                                              onPressed: () {
                                                Get.back();
                                              },
                                              icon: const Icon(
                                                Icons.close,
                                                color: Colors.white,
                                              )),
                                        ),
                                        const Divider(
                                          color: Colors.white12,
                                        ),
                                        newPlaylist(
                                          Icons.playlist_add,
                                          'Playlist',
                                          () {
                                            Get.back();
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return Dialog(
                                                    child: newPlaylistCreate(
                                                  songId: const [],
                                                ));
                                              },
                                            );
                                          },
                                        ),
                                        newPlaylist(
                                          CupertinoIcons
                                              .dot_radiowaves_left_right,
                                          'Mix',
                                          () {
                                            Get.back();
                                          },
                                        ),
                                        newPlaylist(
                                          CupertinoIcons.person_2_fill,
                                          'Taste match',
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
                        child: const Icon(
                          Icons.add,
                          color: Colors.black,
                        ),
                      ),
                    )
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

class library_body extends StatefulWidget {
  const library_body({super.key});

  @override
  State<library_body> createState() => _library_bodyState();
}

class _library_bodyState extends State<library_body> {
  final Library_Controller controller = Get.find<Library_Controller>();
  final user_details_controller user = Get.find<user_details_controller>();
  final Playlist_Controller playlist_song = Get.find<Playlist_Controller>();
  final Like_Controller like = Get.find();

  @override
  void initState() {
    playlist_song.show_user_playlist();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 100,
      color: Colors.red,
      backgroundColor: Colors.black,
      onRefresh: ()async{
        playlist_song.show_user_playlist();
      },
      child: ListView(
        shrinkWrap: true,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16, bottom: 20),
            child: Text(
              "Recently played",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          GestureDetector(
            onTap: () {
              Get.toNamed(App_route.like_page, id: 4);
            },
            child: ListTile(
              style: ListTileStyle.drawer,
              leading: Image.asset('assets/liked_pic.png'),
              title: const Text(
                'Liked Music',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              subtitle: const Text(
                '📌 Auto playlist',
                style: TextStyle(color: Colors.grey),
              ),
              trailing:  IconButton(
                onPressed: () {
                  Get.bottomSheet(
                    elevation: 5,
                    DraggableScrollableSheet(builder:
                        (BuildContext context,
                        ScrollController scrollController) {
                      return ContextBottomSheet(
                          controllers: scrollController,
                          context: ActionContext(
                              entityType: EntityType.like,
                              entity: like.like_song,
                              page: PageContext.like,
                              isOwner: false,
                              isSaved: false));
                    }),
                    isScrollControlled: true,
                  );
                },
                icon:Icon(Icons.more_vert),
                color: Colors.white,
              ),
            ),
          ),
          // ElevatedButton(
          //     onPressed: () {
          //       playlist_song.show_user_playlist();
          //     },
          //     child: Text('playlist')),
          Obx(() {
            if (controller.is_loading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            if (controller.error.value.isNotEmpty) {
              return Center(
                child: Text(controller.error.value),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: playlist_song.user_playlist.length,
              itemBuilder: (context, index) {
                final playlist = playlist_song.user_playlist[index];
                return ListTile(
                  onTap: () {
                    playlist_song.get_user_pick_song_playlist(playlist.id);
                    Get.toNamed(App_route.playlist_page, id: 4);
                  },
                  onLongPress: () {
                    Get.bottomSheet(
                      elevation: 5,
                      DraggableScrollableSheet(builder: (BuildContext context,
                          ScrollController scrollController) {
                        return ContextBottomSheet(
                            controllers: scrollController,
                            context: ActionContext(
                                entityType: EntityType.playlist,
                                entity: playlist,
                                page: PageContext.library,
                                songIndex: index,
                                isOwner: false,
                                isSaved: false));
                      }),
                      isScrollControlled: true,
                    );
                  },
                  leading:
                      Container(
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: Colors.white, width: 0.5)),
                          width: 55,
                          height: 55,
                          child: Image.network(
                            // headers: {'ngrok-skip-browser-warning': 'true'},
                            playlist.playlistcoverimage ??"data:image/jpeg;base64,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",fit: BoxFit.cover,)),
                  title: Text(
                    playlist.playlistName ?? 'unknown',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                  subtitle: Text(
                    'Playlist . ${user.user.value!.userName} . ${playlist.songs!.length} Tracks',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: IconButton(
                      onPressed: () { 
                        Get.bottomSheet(
                          elevation: 5,
                          DraggableScrollableSheet(builder: (BuildContext context,
                              ScrollController scrollController) {
                            return ContextBottomSheet(
                                controllers: scrollController,
                                context: ActionContext(
                                    entityType: EntityType.playlist,
                                    entity: playlist,
                                    page: PageContext.library,
                                    songIndex: index,
                                    isOwner: false,
                                    isSaved: false));
                          }),
                          isScrollControlled: true,
                        );
                      },
                      icon: const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                      )),
                );
              },
            );
          }),
        ],
      ),
    );
  }
}

class showPlaylistBottom extends StatefulWidget {
  const showPlaylistBottom({super.key});

  @override
  State<showPlaylistBottom> createState() => _showPlaylistBottomState();
}

class _showPlaylistBottomState extends State<showPlaylistBottom> {
  final Library_Controller library_controller = Get.find<Library_Controller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              title: const Text(
                'Views by',
                style: TextStyle(color: Colors.white),
              ),
              trailing: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                  )),
            ),
            const Divider(
              color: Colors.white12,
            ),
            ListTile(
              onTap: () {
                library_controller.change_current_index(0, 'Library');
                Get.back();
              },
              leading: library_controller.current_page_title == 'Library'
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                    )
                  : const SizedBox(
                      width: 5,
                    ),
              title: const Text(
                'Library',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
            ListTile(
              onTap: () {
                library_controller.get_current_lib_index();
                Get.back();
              },
              leading: library_controller.current_page_title == 'Download'
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                    )
                  : const SizedBox(
                      width: 5,
                    ),
              title: const Text(
                'Download',
                style: TextStyle(color: Colors.white),
              ),
            ),
            ListTile(
              onTap: () {
                library_controller.change_current_index(1, 'Device Files');
                Get.back();
              },
              leading: library_controller.current_page_title == 'Device Files'
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                    )
                  : const SizedBox(
                      width: 5,
                    ),
              title: const Text(
                'Device Files',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
