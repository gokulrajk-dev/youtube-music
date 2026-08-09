import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youtube_music/core/action/action_context.dart';
import 'package:youtube_music/data/data_module/song_module.dart';

import '../module/pages/globle_bottom_sheet/globle_bottom_sheet_views.dart';

class SongListViews extends StatelessWidget {
  final List<Song> songs;
  final void Function(Song song) onTap;
  final dynamic typeOfcontext;

  const SongListViews({
    super.key,
    required this.songs,
    required this.onTap,
    required this.typeOfcontext,
  });

  @override
  Widget build(BuildContext context) {
    if (songs.isEmpty) {
      return const Center(
        child: Text(
          'No songs available',
          style: TextStyle(color: Colors.white),
        ),
      );
    }
    return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 200),
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final playlist_songs = songs[index];
          return ListTile(
            onTap: () => onTap(playlist_songs),
            onLongPress: () {
              Get.bottomSheet(
                DraggableScrollableSheet(
                  builder: (BuildContext context,
                      ScrollController scrollController) {
                    return ContextBottomSheet(
                        controllers: scrollController,
                        context: ActionContext(
                            entityType: EntityType.song,
                            entity: playlist_songs,
                            songIndex: index,
                            page: typeOfcontext,
                            isOwner: true,
                            isSaved: false));
                  },
                ),
                isScrollControlled: true,
              );
            },
            style: ListTileStyle.drawer,
            leading: playlist_songs.coverImage != null
                ? Container(
                    height: 60,
                    width: 60,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Image.network(
                      playlist_songs.coverImage!,
                      fit: BoxFit.cover,
                    ))
                : const Icon(Icons.music_note, color: Colors.white),
            title: Text(
              playlist_songs.title ?? "Unknown",
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20),
            ),
            subtitle: Text(
              playlist_songs.artist
                      ?.map((artist) => artist.artistName)
                      .join(', ') ??
                  "",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: IconButton(
              onPressed: () {
                Get.bottomSheet(
                  DraggableScrollableSheet(
                    builder: (BuildContext context,
                        ScrollController scrollController) {
                      return ContextBottomSheet(
                          controllers: scrollController,
                          context: ActionContext(
                              entityType: EntityType.song,
                              entity: playlist_songs,
                              songIndex: index,
                              page: typeOfcontext,
                              isOwner: true,
                              isSaved: false));
                    },
                  ),
                  isScrollControlled: true,
                );
              },
              icon: const Icon(
                Icons.more_vert,
                color: Colors.white,
              ),
            ),
          );
        });
  }
}
