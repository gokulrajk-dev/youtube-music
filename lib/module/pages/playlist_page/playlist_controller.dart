import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:youtube_music/core/base/base_controller.dart';
import 'package:youtube_music/data/data_module/playlist.dart';
import 'package:youtube_music/data/user_respository/user_playlist_respository.dart';
import 'package:youtube_music/route/app_route.dart';
import 'package:youtube_music/services/helper_code/helper_code.dart';

import '../main_home_page/main_home_page_controller.dart';

class Playlist_Controller extends base_controller {
  final user_playlist_song = Rxn<Playlist>();
  final UserPlaylistCrud userPlaylistCrud = UserPlaylistCrud();
  final RxList<Playlist> user_playlist = <Playlist>[].obs;
  final UserPlaylistCrud playlistCrud = UserPlaylistCrud();
  final isPublic = true.obs;
  final main_page = Get.find<Main_Home_Page_Controller>();
  final isEditing = false.obs;
  final ImagePicker picker = ImagePicker();

  void isEditOrNot() {
    isEditing.value = !isEditing.value;
  }

  Future<void> imagePicker(String source) async {
    final XFile? image = await picker.pickImage(
      source: source== "gallery" ?ImageSource.gallery:ImageSource.camera,
    );

    if (image != null) {
      final result = await userPlaylistCrud.updateUserPlaylistPhoto(
        user_playlist_song.value!.id,
        image,
      );

      if (result?.statusCode == 200) {
        user_playlist_song.value = Playlist.fromJson(result!.data);
        final index = user_playlist.indexWhere((e)=> e.id == user_playlist_song.value!.id,);
        user_playlist[index] = user_playlist_song.value!;
        Get.snackbar(
          "Message",
          "Playlist image updated successfully",
        );
      }
    }
  }

  Future<void> show_user_playlist() async {
    try {
      get_isloading(true);
      noerror();
      final result = await playlistCrud.Get_user_playlist();
      user_playlist.value = result;
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

  Future<void> get_user_pick_song_playlist(int pickPlaylistId) async {
    try {
      get_isloading(true);
      noerror();
      user_playlist_song.value =
      await userPlaylistCrud.retrieveUserPlaylist(pickPlaylistId);
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

  void ispubliced(bool value) {
    isPublic.value = value;
  }

  Future<void> create_User_play(String playname, String description,
      bool isPublic, List<int> songId) async {
    try {
      final status = await playlistCrud.createUserPlaylist(
          playname, description, isPublic, songId);
      if (status!.statusCode == 201) {
        final data = status.data;
        await get_user_pick_song_playlist(data['id']);
        final naviId = NavHelper.getNavId(main_page.current_index.value);
        Get.toNamed(App_route.playlist_page, id: naviId);
        user_playlist.add(user_playlist_song.value!);
        user_playlist.refresh();
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> update_Playlist_details(int id, String playListName,
      String description, bool isPublic) async {
    try {
      final result = await playlistCrud.updateUserPlaylist(
          id, playListName, description, isPublic);
      if (result!.statusCode == 200) {
        user_playlist_song.value = Playlist.fromJson(result.data);
        final index = user_playlist.indexWhere((e)=> e.id == user_playlist_song.value!.id,);
        user_playlist[index] = user_playlist_song.value!;
        Get.snackbar("message", "playlist data update");
      }
    } catch (e) {
      print("update playlist : ${e.toString()}");
    }
  }

  Future<void> deleteExistPlaylist(int playlistId, int index) async {
    final status = await playlistCrud.deleteUserPlaylist(playlistId);
    if (status == 204) {
      var playlist = user_playlist.removeAt(index);
      user_playlist.refresh();
      showGlobalMessage(
          "${playlist.playlistName} playlist delete successfully");
    }
  }

  Future<void> addedSongToPlaylist(int playlistId, List<int> songId,
      String action) async {
    final status =
    await playlistCrud.songsAddedPlaylist(playlistId, songId, action);
    if (status == 201) {
      showGlobalMessage(
          "Saved to playlist ${user_playlist_song.value!.playlistName}");
    } else {
      showGlobalMessage("this track is already added to the playlist");
    }
  }

  Future<void> autoAddedSongToPlaylist(int playlistId, dynamic songId,
      String action) async {
    if (songId is int) {
      await addedSongToPlaylist(playlistId, [songId], action);
    } else if (songId is List<int>) {
      await addedSongToPlaylist(playlistId, songId, action);
    }
  }

  Future<void> removeSongFromPlaylist(int playlistId, List<int> songId,
      String action, int index) async {
    final status =
    await playlistCrud.songsAddedPlaylist(playlistId, songId, action);
    if (status == 204) {
      user_playlist_song.value!.songs!.removeAt(index);
      user_playlist_song.refresh();
      showGlobalMessage(
          "Remove from playlist ${user_playlist_song.value!.playlistName}");
    } else {
      showGlobalMessage("no song found in the playlist");
    }
  }
}
