import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_music/core/action/action_context.dart';
import 'package:youtube_music/module/pages/Album/album_controller.dart';
import 'package:youtube_music/module/pages/Artist/artist_controller.dart';
import 'package:youtube_music/module/pages/Mix_page/mixController.dart';
import 'package:youtube_music/module/pages/home/controllers/user_data_controller.dart';
import 'package:youtube_music/route/app_route.dart';

import '../../../services/notification_service/notification_service.dart';
import '../globle_bottom_sheet/globle_bottom_sheet_views.dart';
import '../like_page/like_controller.dart';
import '../main_home_page/main_home_page_controller.dart';
import 'controllers/all_song_controller.dart';

// ── Dark theme palette ─────────────────────────────────────────────────────────
const _kBg = Color(0xFF0C0C14);
const _kCard = Color(0xFF15151F);
const _kText = Color(0xFFF0ECE4);
const _kAccent = Color(0xFF818CF8);
const _kAccentDeep = Color(0xFF4F46E5);

class home_page extends StatefulWidget {
  const home_page({super.key});

  @override
  State<home_page> createState() => _home_pageState();
}

class _home_pageState extends State<home_page> {
  final Main_Home_Page_Controller main_home =
      Get.find<Main_Home_Page_Controller>();
  final user_details_controller controller =
      Get.find<user_details_controller>();
  final get_all_song_controller controller_song =
      Get.find<get_all_song_controller>();
  final get_current_song pick_current_song = Get.find<get_current_song>();
  final Like_Controller like = Get.find<Like_Controller>();
  final Album_Controller album_song = Get.find<Album_Controller>();
  final Artist_Controller artist_song = Get.find<Artist_Controller>();
  final MixController mix_con = Get.find<MixController>();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        FirebaseNotificationService().initialize();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: _kBg,
        body: RefreshIndicator(
          color: _kAccent,
          displacement: 100,
          backgroundColor: _kCard,
          onRefresh: () async {
            controller_song.connectSocket();
            await main_home.refreshHome([
              controller.fetch_user(),
              controller_song.get_all_songs(),
              controller_song.get_all_Mix(),
              like.get_current_user_like_songs(),
              album_song.get_song_album(),
              artist_song.get_full_aritist_list(),
            ]);
          },
          child: CustomScrollView(
            slivers: [
              // ── App Bar ───────────────────────────────────────────
              SliverAppBar(
                backgroundColor: _kBg,
                elevation: 0,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                          ),
                        ),
                        child: const Icon(Icons.play_arrow_rounded,
                            color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ),
                leadingWidth: 60,
                floating: true,
                actions: [
                  IconButton(
                    onPressed: () {
                      Get.toNamed(App_route.history_page, id: 1);
                    },
                    icon: const Icon(Icons.history_rounded),
                    color: _kText.withOpacity(0.65),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded),
                    color: _kText.withOpacity(0.65),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(App_route.profile_page);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Obx(() {
                        final user = controller.user.value;
                        return Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF7C3AED), Color(0xFFDB2777)],
                            ),
                          ),
                          child: ClipOval(
                            child: user == null
                                ? Image.asset('assets/_joker1.png',
                                    fit: BoxFit.cover)
                                : Image(
                                    image: NetworkImage(
                                      user.photoUrl,
                                      // headers: {
                                      //   'ngrok-skip-browser-warning': 'true'
                                      // },
                                    ),
                                    fit: BoxFit.cover),
                          ),
                        );
                      }),
                    ),
                  )
                ],
              ),

              // ── Genre chips ───────────────────────────────────────
              SliverPersistentHeader(
                pinned: true,
                delegate: pinnedHeaderDelegate(
                  height: 50,
                  child: Container(
                    color: _kBg,
                    height: 100,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: Obx(
                        () => ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: controller_song.FullMix.length,
                          itemBuilder: (BuildContext context, int index) {
                            final mixname = controller_song.FullMix[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Obx(() {
                                final isSelected =
                                    controller_song.currentIndex.value == index;
                                return GestureDetector(
                                  onTap: () {
                                    controller_song.indexChange(
                                        index, mixname.name ?? "");
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      gradient: isSelected
                                          ? const LinearGradient(colors: [
                                              _kAccentDeep,
                                              Color(0xFF7C3AED)
                                            ])
                                          : null,
                                      color: isSelected
                                          ? null
                                          : Colors.white.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.transparent
                                            : Colors.white.withOpacity(0.10),
                                        width: 0.5,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "${mixname.name}",
                                        style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : _kText.withOpacity(0.55),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ── Section: Quick Picks ──────────────────────────────
              SliverToBoxAdapter(
                child: _sectionHeader('Quick Picks'),
              ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: 420,
                  child: Obx(() {
                    if (controller_song.is_loading.value) {
                      return const Center(
                        child: CircularProgressIndicator(color: _kAccent),
                      );
                    }

                    if (controller_song.songs.isEmpty) {
                      return Center(
                        child: Text(
                          'No songs available',
                          style: TextStyle(color: _kText.withOpacity(0.40)),
                        ),
                      );
                    }

                    return PageView.builder(
                      itemCount: (controller_song.songs.length / 4).ceil(),
                      controller: PageController(viewportFraction: 0.92),
                      itemBuilder: (context, index) {
                        final startIndex = index * 4;
                        final endIndex = (startIndex + 4)
                            .clamp(0, controller_song.songs.length);
                        final pageSongs =
                            controller_song.songs.sublist(startIndex, endIndex);
                        // final song = controller_song.songs[index];
                        return Column(
                          children: pageSongs.map((song) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: GestureDetector(
                                onTap: () {
                                  pick_current_song.autoSongType(song, 0);
                                  Get.toNamed(
                                      App_route.full_screen_media_player_page);
                                },
                                onLongPress: () {
                                  Get.bottomSheet(
                                    elevation: 5,
                                    DraggableScrollableSheet(builder:
                                        (BuildContext context,
                                            ScrollController scrollController) {
                                      return ContextBottomSheet(
                                          controllers: scrollController,
                                          context: ActionContext(
                                              entityType: EntityType.song,
                                              entity: song,
                                              page: PageContext.home,
                                              isOwner: true,
                                              isSaved: false));
                                    }),
                                    isScrollControlled: true,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: _kCard,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        color: Colors.white.withOpacity(0.07),
                                        width: 0.5),
                                  ),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: CachedNetworkImage(
                                          imageUrl: song.coverImage ?? '',
                                          // httpHeaders: {
                                          //   'ngrok-skip-browser-warning': 'true'
                                          // },
                                          height: 66,
                                          width: 66,
                                          placeholder: (context, url) =>
                                              Container(
                                            height: 66,
                                            width: 66,
                                            color: const Color(0xFF1E1040),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Container(
                                            height: 66,
                                            width: 66,
                                            color: const Color(0xFF1E1040),
                                            child: const Icon(
                                                Icons.music_note_rounded,
                                                color: _kAccent),
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              song.title ?? "unknown",
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                  color: _kText),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              song.artist!
                                                  .map((artist) =>
                                                      artist.artistName)
                                                  .join(','),
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 1,
                                              softWrap: true,
                                              style: TextStyle(
                                                  color:
                                                      _kText.withOpacity(0.40),
                                                  fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          Get.bottomSheet(
                                            elevation: 5,
                                            DraggableScrollableSheet(builder:
                                                (BuildContext context,
                                                    ScrollController
                                                        scrollController) {
                                              return ContextBottomSheet(
                                                  controllers: scrollController,
                                                  context: ActionContext(
                                                      entityType:
                                                          EntityType.song,
                                                      entity: song,
                                                      page: PageContext.home,
                                                      isOwner: true,
                                                      isSaved: false));
                                            }),
                                            isScrollControlled: true,
                                          );
                                        },
                                        icon: Icon(
                                          Icons.more_vert_rounded,
                                          color: _kText.withOpacity(0.35),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    );
                  }),
                ),
              ),

              // ── Section: Quick Picks Album ────────────────────────
              SliverToBoxAdapter(
                child: Obx(() {
                  if (controller_song.currentIndex.value == -1) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionHeader('Quick Picks Album'),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 16.0,
                            bottom: 10,
                          ),
                          child: SizedBox(
                            height: 200,
                            // color: Colors.red,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: album_song.album_song.map((album) {
                                  return album.songAlbum!.isEmpty
                                      ? const SizedBox()
                                      : GestureDetector(
                                          onLongPress: () {
                                            Get.bottomSheet(
                                              elevation: 5,
                                              DraggableScrollableSheet(
                                                builder: (
                                                  BuildContext context,
                                                  ScrollController
                                                      scrollController,
                                                ) {
                                                  return ContextBottomSheet(
                                                    controllers:
                                                        scrollController,
                                                    context: ActionContext(
                                                      entityType:
                                                          EntityType.album,
                                                      entity: album,
                                                      page: PageContext.home,
                                                      isOwner: false,
                                                      isSaved: false,
                                                    ),
                                                  );
                                                },
                                              ),
                                              isScrollControlled: true,
                                            );
                                          },
                                          onTap: () async {
                                            await album_song
                                                .retrive_album_song_con(
                                                    album.id);

                                            Get.toNamed(
                                              App_route.album_page,
                                              id: 1,
                                            );
                                          },
                                          child: Container(
                                            width: 160,
                                            color: Colors.transparent,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 8.0,
                                                right: 8,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    clipBehavior: Clip.hardEdge,
                                                    width: 150,
                                                    height: 150,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      gradient:
                                                          const LinearGradient(
                                                        colors: [
                                                          Color(0xFF1E1040),
                                                          Color(0xFF1E3A5F),
                                                        ],
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: _kAccentDeep
                                                              .withOpacity(
                                                                  0.20),
                                                          blurRadius: 16,
                                                          offset: const Offset(
                                                              0, 6),
                                                        ),
                                                      ],
                                                    ),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      child: album.coverImage ==
                                                              null
                                                          ? Image.asset(
                                                              'assets/_joker1.png',
                                                              fit: BoxFit.cover,
                                                            )
                                                          : CachedNetworkImage(
                                                              imageUrl: album
                                                                  .coverImage!,
                                                              fit: BoxFit.cover,
                                                              placeholder: (c,
                                                                      u) =>
                                                                  const SizedBox(),
                                                              errorWidget: (c,
                                                                      u, e) =>
                                                                  const Icon(
                                                                Icons
                                                                    .album_outlined,
                                                                color: _kAccent,
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Text(
                                                    album.title ?? "unknown",
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                      color: _kText,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    album.artists!
                                                        .map(
                                                          (artist) =>
                                                              artist.artistName,
                                                        )
                                                        .join(','),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color: _kText
                                                          .withOpacity(0.35),
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                        _sectionHeader('Quick Picks Artist'),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 16.0, bottom: 10),
                          child: SizedBox(
                            height: 210,
                            child: Obx(
                              () => SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children:
                                      artist_song.get_artist.map((artist) {
                                    return artist.artistName!.isEmpty
                                        ? const SizedBox()
                                        : GestureDetector(
                                            onLongPress: () {
                                              Get.bottomSheet(
                                                elevation: 5,
                                                DraggableScrollableSheet(
                                                    builder: (BuildContext
                                                            context,
                                                        ScrollController
                                                            scrollController) {
                                                  return ContextBottomSheet(
                                                      controllers:
                                                          scrollController,
                                                      context: ActionContext(
                                                          entityType:
                                                              EntityType.artist,
                                                          entity: artist,
                                                          page:
                                                              PageContext.home,
                                                          isOwner: false,
                                                          isSaved: false));
                                                }),
                                                isScrollControlled: true,
                                              );
                                            },
                                            onTap: () {
                                              artist_song
                                                  .retrive_artist_with_song(
                                                      artist.id);
                                              Get.toNamed(App_route.artist_page,
                                                  id: 1);
                                            },
                                            child: Container(
                                              width: 140,
                                              color: Colors.transparent,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 120,
                                                      height: 120,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            _kAccentDeep,
                                                            Color(0xFFDB2777)
                                                          ],
                                                        ),
                                                      ),
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2.5),
                                                      child: ClipOval(
                                                        child: artist
                                                                    .artistImage !=
                                                                null
                                                            ? CachedNetworkImage(
                                                                imageUrl: artist
                                                                        .artistImage ??
                                                                    '',
                                                                placeholder:
                                                                    (context,
                                                                            url) =>
                                                                        Container(
                                                                  color: const Color(
                                                                      0xFF1E1040),
                                                                ),
                                                                errorWidget: (context,
                                                                        url,
                                                                        error) =>
                                                                    Container(
                                                                  color: const Color(
                                                                      0xFF1E1040),
                                                                  child: const Icon(
                                                                      Icons
                                                                          .person,
                                                                      color:
                                                                          _kAccent),
                                                                ),
                                                                width: 120,
                                                                height: 120,
                                                                fit: BoxFit
                                                                    .cover,
                                                              )
                                                            : Image.asset(
                                                                'assets/_joker1.png',
                                                                fit: BoxFit
                                                                    .cover),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 8),
                                                    Text(
                                                      artist.artistName ??
                                                          "unknown",
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 14,
                                                          color: _kText),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  if (controller_song.is_loading.value) {
                    return const Center(
                      child: CircularProgressIndicator(color: _kAccent),
                    );
                  }

                  if (controller_song.songs.isEmpty) {
                    return Center(
                      child: Text(
                        'No songs available',
                        style: TextStyle(color: _kText.withOpacity(0.40)),
                      ),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader('Quick Picks mix'),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller_song
                              .findFullMix.first.mix_filter!.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.72,
                          ),
                          itemBuilder: (context, index) {
                            final mix = controller_song
                                .findFullMix.first.mix_filter![index];
                            return GestureDetector(
                              onLongPress: () {
                                Get.bottomSheet(
                                  elevation: 5,
                                  DraggableScrollableSheet(
                                    builder: (BuildContext context,
                                        ScrollController scrollController) {
                                      return ContextBottomSheet(
                                        controllers: scrollController,
                                        context: ActionContext(
                                          entityType: EntityType.mix,
                                          entity: mix,
                                          page: PageContext.home,
                                          isOwner: false,
                                          isSaved: false,
                                        ),
                                      );
                                    },
                                  ),
                                  isScrollControlled: true,
                                );
                              },
                              onTap: () {
                                mix_con.retrive_find_mix(mix.id);
                                Get.toNamed(App_route.findmix, id: 1);
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      clipBehavior: Clip.hardEdge,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFF1E1040),
                                            Color(0xFF1E3A5F)
                                          ],
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                _kAccentDeep.withOpacity(0.20),
                                            blurRadius: 16,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: mix.image == null
                                            ? Image.asset('assets/_joker1.png',
                                                fit: BoxFit.cover)
                                            : CachedNetworkImage(
                                                imageUrl: mix.image!,
                                                fit: BoxFit.cover,
                                                placeholder: (c, u) =>
                                                    const SizedBox(),
                                                errorWidget: (c, u, e) =>
                                                    const Icon(
                                                  Icons.album_outlined,
                                                  color: _kAccent,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    mix.name ?? "unknown",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      color: _kText,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    mix.description ?? "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: _kText.withOpacity(0.35),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 500),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Reusable section header ─────────────────────────────────────────────

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        20,
        16,
        12,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: _kText,
              letterSpacing: -0.2,
            ),
          ),
          const Spacer(),
          const Text(
            'See all',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _kAccent,
            ),
          ),
        ],
      ),
    );
  }
}

class pinnedHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  pinnedHeaderDelegate({required this.child, required this.height});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      color: _kBg,
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant pinnedHeaderDelegate oldDelegate) {
    return false;
  }
}

//
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:youtube_music/core/action/action_context.dart';
// import 'package:youtube_music/module/pages/Album/album_controller.dart';
// import 'package:youtube_music/module/pages/Artist/artist_controller.dart';
// import 'package:youtube_music/module/pages/home/controllers/user_data_controller.dart';
// import 'package:youtube_music/route/app_route.dart';
//
// import '../../../services/notification_service/notification_service.dart';
// import '../globle_bottom_sheet/globle_bottom_sheet_views.dart';
// import '../like_page/like_controller.dart';
// import '../main_home_page/main_home_page_controller.dart';
// import 'controllers/all_song_controller.dart';
//
// // ── Dark theme palette ─────────────────────────────────────────────────────────
// const _kBg = Color(0xFF0C0C14);
// const _kCard = Color(0xFF15151F);
// const _kText = Color(0xFFF0ECE4);
// const _kAccent = Color(0xFF818CF8);
// const _kAccentDeep = Color(0xFF4F46E5);
//
// // ── Shimmer skeleton box ─────────────────────────────────────────────────
// class _ShimmerBox extends StatefulWidget {
//   final double width;
//   final double height;
//   final BorderRadius? borderRadius;
//   final BoxShape shape;
//
//   const _ShimmerBox({
//     required this.width,
//     required this.height,
//     this.borderRadius,
//     this.shape = BoxShape.rectangle,
//   });
//
//   @override
//   State<_ShimmerBox> createState() => _ShimmerBoxState();
// }
//
// class _ShimmerBoxState extends State<_ShimmerBox>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//   late final Animation<double> _opacity;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     )..repeat(reverse: true);
//     _opacity = Tween<double>(begin: 0.25, end: 0.55).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _opacity,
//       builder: (context, child) {
//         return Container(
//           width: widget.width,
//           height: widget.height,
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(_opacity.value * 0.12),
//             shape: widget.shape,
//             borderRadius:
//             widget.shape == BoxShape.circle ? null : (widget.borderRadius ?? BorderRadius.circular(8)),
//           ),
//         );
//       },
//     );
//   }
// }
//
// // ── Skeleton: song row (matches Quick Picks card) ─────────────────────────
// Widget _skeletonSongCard() {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: _kCard,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.white.withOpacity(0.07), width: 0.5),
//       ),
//       child: Row(
//         children: [
//           _ShimmerBox(
//             width: 66,
//             height: 66,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _ShimmerBox(
//                   width: 140,
//                   height: 14,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 const SizedBox(height: 8),
//                 _ShimmerBox(
//                   width: 90,
//                   height: 10,
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
//
// // ── Skeleton: album/mix card (150x150 square) ─────────────────────────────
// Widget _skeletonAlbumCard() {
//   return Container(
//     width: 160,
//     color: Colors.transparent,
//     child: Padding(
//       padding: const EdgeInsets.only(left: 8.0, right: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _ShimmerBox(
//             width: 150,
//             height: 150,
//             borderRadius: BorderRadius.circular(14),
//           ),
//           const SizedBox(height: 8),
//           _ShimmerBox(width: 110, height: 13, borderRadius: BorderRadius.circular(4)),
//           const SizedBox(height: 6),
//           _ShimmerBox(width: 80, height: 10, borderRadius: BorderRadius.circular(4)),
//         ],
//       ),
//     ),
//   );
// }
//
// // ── Skeleton: artist card (120x120 circle) ────────────────────────────────
// Widget _skeletonArtistCard() {
//   return Container(
//     width: 140,
//     color: Colors.transparent,
//     child: Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const _ShimmerBox(
//             width: 120,
//             height: 120,
//             shape: BoxShape.circle,
//           ),
//           const SizedBox(height: 8),
//           _ShimmerBox(width: 90, height: 13, borderRadius: BorderRadius.circular(4)),
//         ],
//       ),
//     ),
//   );
// }
//
// class home_page extends StatefulWidget {
//   const home_page({super.key});
//
//   @override
//   State<home_page> createState() => _home_pageState();
// }
//
// class _home_pageState extends State<home_page> {
//   final Main_Home_Page_Controller main_home =
//   Get.find<Main_Home_Page_Controller>();
//   final user_details_controller controller =
//   Get.find<user_details_controller>();
//   final get_all_song_controller controller_song =
//   Get.find<get_all_song_controller>();
//   final get_current_song pick_current_song = Get.find<get_current_song>();
//   final Like_Controller like = Get.find<Like_Controller>();
//   final Album_Controller album_song = Get.find<Album_Controller>();
//   final Artist_Controller artist_song = Get.find<Artist_Controller>();
//
//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(seconds: 5), () {
//       if (mounted) {
//         FirebaseNotificationService().initialize();
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: _kBg,
//         body: RefreshIndicator(
//           color: _kAccent,
//           displacement: 100,
//           backgroundColor: _kCard,
//           onRefresh: () async {
//             controller_song.connectSocket();
//             await main_home.refreshHome([
//               controller.fetch_user(),
//               controller_song.get_all_songs(),
//               controller_song.get_all_Mix(),
//               like.get_current_user_like_songs(),
//               album_song.get_song_album(),
//               artist_song.get_full_aritist_list(),
//             ]);
//           },
//           child: CustomScrollView(
//             slivers: [
//               // ── App Bar ───────────────────────────────────────────
//               SliverAppBar(
//                 backgroundColor: _kBg,
//                 elevation: 0,
//                 leading: Padding(
//                   padding: const EdgeInsets.only(left: 12),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Container(
//                         width: 30,
//                         height: 30,
//                         decoration: const BoxDecoration(
//                           shape: BoxShape.circle,
//                           gradient: LinearGradient(
//                             colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
//                           ),
//                         ),
//                         child: const Icon(Icons.play_arrow_rounded,
//                             color: Colors.white, size: 18),
//                       ),
//                     ],
//                   ),
//                 ),
//                 leadingWidth: 60,
//                 floating: true,
//                 actions: [
//                   IconButton(
//                     onPressed: () {
//                       Get.toNamed(App_route.history_page, id: 1);
//                     },
//                     icon: const Icon(Icons.history_rounded),
//                     color: _kText.withOpacity(0.65),
//                   ),
//                   IconButton(
//                     onPressed: () {},
//                     icon: const Icon(Icons.notifications_none_rounded),
//                     color: _kText.withOpacity(0.65),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Get.toNamed(App_route.profile_page);
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.only(right: 14),
//                       child: Obx(() {
//                         final user = controller.user.value;
//                         return Container(
//                           width: 34,
//                           height: 34,
//                           decoration: const BoxDecoration(
//                             shape: BoxShape.circle,
//                             gradient: LinearGradient(
//                               colors: [Color(0xFF7C3AED), Color(0xFFDB2777)],
//                             ),
//                           ),
//                           child: ClipOval(
//                             child: user == null
//                                 ? Image.asset('assets/_joker1.png',
//                                 fit: BoxFit.cover)
//                                 : Image(
//                                 image: NetworkImage(
//                                   user.photoUrl,
//                                   headers: {
//                                     'ngrok-skip-browser-warning': 'true'
//                                   },
//                                 ),
//                                 fit: BoxFit.cover),
//                           ),
//                         );
//                       }),
//                     ),
//                   )
//                 ],
//               ),
//
//               // ── Genre chips ───────────────────────────────────────
//               SliverPersistentHeader(
//                 pinned: true,
//                 delegate: pinnedHeaderDelegate(
//                   height: 50,
//                   child: Container(
//                     color: _kBg,
//                     height: 100,
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 16.0),
//                       child: Obx(
//                             () => ListView.builder(
//                           shrinkWrap: true,
//                           physics: const BouncingScrollPhysics(),
//                           scrollDirection: Axis.horizontal,
//                           itemCount: controller_song.FullMix.length,
//                           itemBuilder: (BuildContext context, int index) {
//                             final mixname = controller_song.FullMix[index];
//                             return Padding(
//                               padding: const EdgeInsets.only(right: 8),
//                               child: Obx(() {
//                                 final isSelected =
//                                     controller_song.currentIndex.value == index;
//                                 return GestureDetector(
//                                   onTap: () {
//                                     controller_song.indexChange(index,mixname.name ?? "");
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 16, vertical: 8),
//                                     decoration: BoxDecoration(
//                                       gradient: isSelected
//                                           ? const LinearGradient(colors: [
//                                         _kAccentDeep,
//                                         Color(0xFF7C3AED)
//                                       ])
//                                           : null,
//                                       color: isSelected
//                                           ? null
//                                           : Colors.white.withOpacity(0.05),
//                                       borderRadius: BorderRadius.circular(20),
//                                       border: Border.all(
//                                         color: isSelected
//                                             ? Colors.transparent
//                                             : Colors.white.withOpacity(0.10),
//                                         width: 0.5,
//                                       ),
//                                     ),
//                                     child: Center(
//                                       child: Text(
//                                         "${mixname.name}",
//                                         style: TextStyle(
//                                           color: isSelected
//                                               ? Colors.white
//                                               : _kText.withOpacity(0.55),
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               }),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // ── Section: Quick Picks ──────────────────────────────
//               SliverToBoxAdapter(
//                 child: _sectionHeader('Quick Picks'),
//               ),
//
//               SliverToBoxAdapter(
//                 child: SizedBox(
//                   height: 100,
//                   child: Obx(() {
//                     if (controller_song.is_loading.value) {
//                       return PageView.builder(
//                         itemCount: 3,
//                         controller: PageController(viewportFraction: 1),
//                         itemBuilder: (context, index) => _skeletonSongCard(),
//                       );
//                     }
//
//                     if (controller_song.songs.isEmpty) {
//                       return Center(
//                         child: Text(
//                           'No songs available',
//                           style: TextStyle(color: _kText.withOpacity(0.40)),
//                         ),
//                       );
//                     }
//
//                     return PageView.builder(
//                       itemCount: controller_song.songs.length,
//                       controller: PageController(viewportFraction: 1),
//                       itemBuilder: (context, index) {
//                         final song = controller_song.songs[index];
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 16, vertical: 8),
//                           child: GestureDetector(
//                             onTap: () {
//                               pick_current_song.autoSongType(song, 0);
//                               Get.toNamed(
//                                   App_route.full_screen_media_player_page);
//                             },
//                             onLongPress: () {
//                               Get.bottomSheet(
//                                 elevation: 5,
//                                 DraggableScrollableSheet(builder:
//                                     (BuildContext context,
//                                     ScrollController scrollController) {
//                                   return ContextBottomSheet(
//                                       controllers: scrollController,
//                                       context: ActionContext(
//                                           entityType: EntityType.song,
//                                           entity: song,
//                                           page: PageContext.home,
//                                           isOwner: true,
//                                           isSaved: false));
//                                 }),
//                                 isScrollControlled: true,
//                               );
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 10),
//                               decoration: BoxDecoration(
//                                 color: _kCard,
//                                 borderRadius: BorderRadius.circular(16),
//                                 border: Border.all(
//                                     color: Colors.white.withOpacity(0.07),
//                                     width: 0.5),
//                               ),
//                               child: Row(
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(12),
//                                     child: CachedNetworkImage(
//                                       imageUrl: song.coverImage ?? '',
//                                       httpHeaders: {
//                                         'ngrok-skip-browser-warning': 'true'
//                                       },
//                                       height: 66,
//                                       width: 66,
//                                       placeholder: (context, url) => _ShimmerBox(
//                                         width: 66,
//                                         height: 66,
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       errorWidget: (context, url, error) =>
//                                           Container(
//                                             height: 66,
//                                             width: 66,
//                                             color: const Color(0xFF1E1040),
//                                             child: const Icon(
//                                                 Icons.music_note_rounded,
//                                                 color: _kAccent),
//                                           ),
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 14),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.center,
//                                       children: [
//                                         Text(
//                                           song.title ?? "unknown",
//                                           maxLines: 1,
//                                           overflow: TextOverflow.ellipsis,
//                                           style: const TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.w700,
//                                               color: _kText),
//                                         ),
//                                         const SizedBox(height: 3),
//                                         Text(
//                                           song.artist!
//                                               .map(
//                                                   (artist) => artist.artistName)
//                                               .join(','),
//                                           overflow: TextOverflow.ellipsis,
//                                           maxLines: 1,
//                                           softWrap: true,
//                                           style: TextStyle(
//                                               color: _kText.withOpacity(0.40),
//                                               fontSize: 12),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   IconButton(
//                                     onPressed: () {
//                                       Get.bottomSheet(
//                                         elevation: 5,
//                                         DraggableScrollableSheet(builder:
//                                             (BuildContext context,
//                                             ScrollController
//                                             scrollController) {
//                                           return ContextBottomSheet(
//                                               controllers: scrollController,
//                                               context: ActionContext(
//                                                   entityType: EntityType.song,
//                                                   entity: song,
//                                                   page: PageContext.home,
//                                                   isOwner: true,
//                                                   isSaved: false));
//                                         }),
//                                         isScrollControlled: true,
//                                       );
//                                     },
//                                     icon: Icon(
//                                       Icons.more_vert_rounded,
//                                       color: _kText.withOpacity(0.35),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   }),
//                 ),
//               ),
//
//               // ── Section: Quick Picks Album ────────────────────────
//               SliverToBoxAdapter(
//                 child: Obx(() {
//                   if (controller_song.currentIndex.value == -1) {
//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _sectionHeader('Quick Picks Album'),
//                         Padding(
//                           padding: const EdgeInsets.only(
//                             left: 16.0,
//                             bottom: 10,
//                           ),
//                           child: SizedBox(
//                             height: 200,
//                             child: album_song.album_song.isEmpty
//                                 ? SingleChildScrollView(
//                               scrollDirection: Axis.horizontal,
//                               child: Row(
//                                 children: List.generate(
//                                   3,
//                                       (i) => _skeletonAlbumCard(),
//                                 ),
//                               ),
//                             )
//                                 : SingleChildScrollView(
//                               scrollDirection: Axis.horizontal,
//                               child: Row(
//                                 children: album_song.album_song.map((album) {
//                                   return album.songAlbum!.isEmpty
//                                       ? const SizedBox()
//                                       : GestureDetector(
//                                     onLongPress: () {
//                                       Get.bottomSheet(
//                                         elevation: 5,
//                                         DraggableScrollableSheet(
//                                           builder: (
//                                               BuildContext context,
//                                               ScrollController
//                                               scrollController,
//                                               ) {
//                                             return ContextBottomSheet(
//                                               controllers:
//                                               scrollController,
//                                               context: ActionContext(
//                                                 entityType:
//                                                 EntityType.album,
//                                                 entity: album,
//                                                 page: PageContext.home,
//                                                 isOwner: false,
//                                                 isSaved: false,
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                         isScrollControlled: true,
//                                       );
//                                     },
//                                     onTap: () async {
//                                       await album_song
//                                           .retrive_album_song_con(
//                                           album.id);
//
//                                       Get.toNamed(
//                                         App_route.album_page,
//                                         id: 1,
//                                       );
//                                     },
//                                     child: Container(
//                                       width: 160,
//                                       color: Colors.transparent,
//                                       child: Padding(
//                                         padding: const EdgeInsets.only(
//                                           left: 8.0,
//                                           right: 8,
//                                         ),
//                                         child: Column(
//                                           crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                           children: [
//                                             Container(
//                                               clipBehavior:
//                                               Clip.hardEdge,
//                                               width: 150,
//                                               height: 150,
//                                               decoration: BoxDecoration(
//                                                 borderRadius:
//                                                 BorderRadius
//                                                     .circular(14),
//                                                 gradient:
//                                                 const LinearGradient(
//                                                   colors: [
//                                                     Color(0xFF1E1040),
//                                                     Color(0xFF1E3A5F),
//                                                   ],
//                                                 ),
//                                                 boxShadow: [
//                                                   BoxShadow(
//                                                     color: _kAccentDeep
//                                                         .withOpacity(
//                                                         0.20),
//                                                     blurRadius: 16,
//                                                     offset:
//                                                     const Offset(
//                                                         0, 6),
//                                                   ),
//                                                 ],
//                                               ),
//                                               child: ClipRRect(
//                                                 borderRadius:
//                                                 BorderRadius
//                                                     .circular(14),
//                                                 child: album
//                                                     .coverImage ==
//                                                     null
//                                                     ? Image.asset(
//                                                   'assets/_joker1.png',
//                                                   fit: BoxFit
//                                                       .cover,
//                                                 )
//                                                     : CachedNetworkImage(
//                                                   imageUrl: album
//                                                       .coverImage!,
//                                                   fit: BoxFit
//                                                       .cover,
//                                                   placeholder: (c,
//                                                       u) =>
//                                                       _ShimmerBox(
//                                                         width: 150,
//                                                         height: 150,
//                                                         borderRadius:
//                                                         BorderRadius
//                                                             .circular(
//                                                             14),
//                                                       ),
//                                                   errorWidget: (c,
//                                                       u, e) =>
//                                                   const Icon(
//                                                     Icons
//                                                         .album_outlined,
//                                                     color:
//                                                     _kAccent,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                             const SizedBox(height: 8),
//                                             Text(
//                                               album.title ?? "unknown",
//                                               maxLines: 1,
//                                               overflow:
//                                               TextOverflow.ellipsis,
//                                               style: const TextStyle(
//                                                 fontWeight:
//                                                 FontWeight.w600,
//                                                 fontSize: 14,
//                                                 color: _kText,
//                                               ),
//                                             ),
//                                             const SizedBox(height: 2),
//                                             Text(
//                                               album.artists!
//                                                   .map(
//                                                     (artist) => artist
//                                                     .artistName,
//                                               )
//                                                   .join(','),
//                                               maxLines: 1,
//                                               overflow:
//                                               TextOverflow.ellipsis,
//                                               style: TextStyle(
//                                                 color: _kText
//                                                     .withOpacity(0.35),
//                                                 fontSize: 12,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 }).toList(),
//                               ),
//                             ),
//                           ),
//                         ),
//                         _sectionHeader('Quick Picks Artist'),
//                         Padding(
//                           padding:
//                           const EdgeInsets.only(left: 16.0, bottom: 10),
//                           child: SizedBox(
//                             height: 210,
//                             child: Obx(
//                                   () => artist_song.get_artist.isEmpty
//                                   ? SingleChildScrollView(
//                                 scrollDirection: Axis.horizontal,
//                                 child: Row(
//                                   children: List.generate(
//                                     3,
//                                         (i) => _skeletonArtistCard(),
//                                   ),
//                                 ),
//                               )
//                                   : SingleChildScrollView(
//                                 scrollDirection: Axis.horizontal,
//                                 child: Row(
//                                   children:
//                                   artist_song.get_artist.map((artist) {
//                                     return artist.artistName!.isEmpty
//                                         ? const SizedBox()
//                                         : GestureDetector(
//                                       onLongPress: () {
//                                         Get.bottomSheet(
//                                           elevation: 5,
//                                           DraggableScrollableSheet(
//                                               builder: (BuildContext
//                                               context,
//                                                   ScrollController
//                                                   scrollController) {
//                                                 return ContextBottomSheet(
//                                                     controllers:
//                                                     scrollController,
//                                                     context: ActionContext(
//                                                         entityType:
//                                                         EntityType
//                                                             .artist,
//                                                         entity: artist,
//                                                         page: PageContext
//                                                             .home,
//                                                         isOwner: false,
//                                                         isSaved: false));
//                                               }),
//                                           isScrollControlled: true,
//                                         );
//                                       },
//                                       onTap: () {
//                                         artist_song
//                                             .retrive_artist_with_song(
//                                             artist.id);
//                                         Get.toNamed(
//                                             App_route.artist_page,
//                                             id: 1);
//                                       },
//                                       child: Container(
//                                         width: 140,
//                                         color: Colors.transparent,
//                                         child: Padding(
//                                           padding: const EdgeInsets
//                                               .symmetric(
//                                               horizontal: 8),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                             CrossAxisAlignment
//                                                 .center,
//                                             children: [
//                                               Container(
//                                                 width: 120,
//                                                 height: 120,
//                                                 decoration:
//                                                 const BoxDecoration(
//                                                   shape:
//                                                   BoxShape.circle,
//                                                   gradient:
//                                                   LinearGradient(
//                                                     colors: [
//                                                       _kAccentDeep,
//                                                       Color(
//                                                           0xFFDB2777)
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 padding:
//                                                 const EdgeInsets
//                                                     .all(2.5),
//                                                 child: ClipOval(
//                                                   child: artist
//                                                       .artistImage !=
//                                                       null
//                                                       ? CachedNetworkImage(
//                                                     imageUrl: artist
//                                                         .artistImage ??
//                                                         '',
//                                                     placeholder:
//                                                         (context,
//                                                         url) =>
//                                                     const _ShimmerBox(
//                                                       width: 120,
//                                                       height:
//                                                       120,
//                                                       shape: BoxShape
//                                                           .circle,
//                                                     ),
//                                                     errorWidget: (context,
//                                                         url,
//                                                         error) =>
//                                                         Container(
//                                                           color: const Color(
//                                                               0xFF1E1040),
//                                                           child: const Icon(
//                                                               Icons.person,
//                                                               color:
//                                                               _kAccent),
//                                                         ),
//                                                     width: 120,
//                                                     height: 120,
//                                                     fit: BoxFit
//                                                         .cover,
//                                                   )
//                                                       : Image.asset(
//                                                       'assets/_joker1.png',
//                                                       fit: BoxFit
//                                                           .cover),
//                                                 ),
//                                               ),
//                                               const SizedBox(
//                                                   height: 8),
//                                               Text(
//                                                 artist.artistName ??
//                                                     "unknown",
//                                                 maxLines: 1,
//                                                 overflow:
//                                                 TextOverflow
//                                                     .ellipsis,
//                                                 style: const TextStyle(
//                                                     fontWeight:
//                                                     FontWeight
//                                                         .w600,
//                                                     fontSize: 14,
//                                                     color: _kText),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     );
//                                   }).toList(),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     );
//                   }
//
//                   if (controller_song.is_loading.value) {
//                     return SizedBox(
//                       height: 225,
//                       child: SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: List.generate(3, (i) => _skeletonAlbumCard()),
//                         ),
//                       ),
//                     );
//                   }
//
//                   if (controller_song.songs.isEmpty) {
//                     return Center(
//                       child: Text(
//                         'No songs available',
//                         style: TextStyle(color: _kText.withOpacity(0.40)),
//                       ),
//                     );
//                   }
//
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _sectionHeader('Quick Picks mix'),
//                       Padding(
//                         padding: const EdgeInsets.only(
//                           left: 16.0,
//                           bottom: 10,
//                         ),
//                         child: SizedBox(
//                           height: 225,
//                           child: SingleChildScrollView(
//                             scrollDirection: Axis.horizontal,
//                             child: Row(
//                               children: controller_song
//                                   .findFullMix.first.mix_filter!
//                                   .map((mix) {
//                                 return GestureDetector(
//                                   onLongPress: () {
//                                     Get.bottomSheet(
//                                       elevation: 5,
//                                       DraggableScrollableSheet(
//                                         builder: (
//                                             BuildContext context,
//                                             ScrollController scrollController,
//                                             ) {
//                                           return ContextBottomSheet(
//                                             controllers: scrollController,
//                                             context: ActionContext(
//                                               entityType: EntityType.album,
//                                               entity: mix,
//                                               page: PageContext.home,
//                                               isOwner: false,
//                                               isSaved: false,
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                       isScrollControlled: true,
//                                     );
//                                   },
//                                   onTap: () async {
//                                     // await album_song
//                                     //     .retrive_album_song_con(album.id);
//                                     //
//                                     // Get.toNamed(
//                                     //   App_route.album_page,
//                                     //   id: 1,
//                                     // );
//                                   },
//                                   child: Container(
//                                     width: 160,
//                                     color: Colors.transparent,
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                         left: 8.0,
//                                         right: 8,
//                                       ),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                         children: [
//                                           Container(
//                                             clipBehavior: Clip.hardEdge,
//                                             width: 150,
//                                             height: 150,
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                               BorderRadius.circular(14),
//                                               gradient: const LinearGradient(
//                                                 colors: [
//                                                   Color(0xFF1E1040),
//                                                   Color(0xFF1E3A5F),
//                                                 ],
//                                               ),
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                   color: _kAccentDeep
//                                                       .withOpacity(0.20),
//                                                   blurRadius: 16,
//                                                   offset: const Offset(0, 6),
//                                                 ),
//                                               ],
//                                             ),
//                                             child: ClipRRect(
//                                               borderRadius:
//                                               BorderRadius.circular(14),
//                                               child: mix.image == null
//                                                   ? Image.asset(
//                                                 'assets/_joker1.png',
//                                                 fit: BoxFit.cover,
//                                               )
//                                                   : CachedNetworkImage(
//                                                 imageUrl: mix.image!,
//                                                 fit: BoxFit.cover,
//                                                 placeholder: (c, u) =>
//                                                     _ShimmerBox(
//                                                       width: 150,
//                                                       height: 150,
//                                                       borderRadius:
//                                                       BorderRadius
//                                                           .circular(14),
//                                                     ),
//                                                 errorWidget: (c, u, e) =>
//                                                 const Icon(
//                                                   Icons.album_outlined,
//                                                   color: _kAccent,
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                           const SizedBox(height: 8),
//                                           Text(
//                                             mix.name ?? "unknown",
//                                             maxLines: 1,
//                                             overflow: TextOverflow.ellipsis,
//                                             style: const TextStyle(
//                                               fontWeight: FontWeight.w600,
//                                               fontSize: 14,
//                                               color: _kText,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 2),
//                                           Text(
//                                             mix.description ?? "",
//                                             style: TextStyle(
//                                               color: _kText.withOpacity(0.35),
//                                               fontSize: 12,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                               }).toList(),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//               ),
//               const SliverToBoxAdapter(
//                 child: SizedBox(height: 500),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ── Reusable section header ─────────────────────────────────────────────
//
//   Widget _sectionHeader(String title) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(
//         16,
//         20,
//         16,
//         12,
//       ),
//       child: Row(
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//               color: _kText,
//               letterSpacing: -0.2,
//             ),
//           ),
//           const Spacer(),
//           const Text(
//             'See all',
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//               color: _kAccent,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class pinnedHeaderDelegate extends SliverPersistentHeaderDelegate {
//   final Widget child;
//   final double height;
//
//   pinnedHeaderDelegate({required this.child, required this.height});
//
//   @override
//   double get minExtent => height;
//
//   @override
//   double get maxExtent => height;
//
//   @override
//   Widget build(
//       BuildContext context, double shrinkOffset, bool overlapsContent) {
//     return Material(
//       color: _kBg,
//       child: child,
//     );
//   }
//
//   @override
//   bool shouldRebuild(covariant pinnedHeaderDelegate oldDelegate) {
//     return false;
//   }
// }
