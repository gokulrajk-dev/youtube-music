import 'dart:convert';

import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:youtube_music/data/data_module/filterMix.dart';
import 'package:youtube_music/data/data_module/genre.dart';
import 'package:youtube_music/data/user_respository/filter_mix_respository.dart';
import 'package:youtube_music/data/user_respository/genre_respository.dart';
import 'package:youtube_music/data/user_respository/song_respository.dart';
import 'package:youtube_music/route/app_route.dart';
import 'package:youtube_music/services/helper_code/helper_code.dart';

import '../../../../core/base/base_controller.dart';
import '../../../../data/data_module/song_module.dart';
import '../../main_home_page/full_screen_media_player/full_screen_player_controller.dart';

class get_all_song_controller extends base_controller {
  final Song_Repository song_repository = Song_Repository();
  final Genre_crud genre_crud = Genre_crud();
  final filterMix filtercrud = filterMix();

  final RxList<Song> songs = <Song>[].obs;
  final RxList<Genre> genres = <Genre>[].obs;
  final RxList<Filtermix> FullMix = <Filtermix>[].obs;
  final RxList<Filtermix> findFullMix = <Filtermix>[].obs;
  final currentIndex = (-1).obs;

  late WebSocketChannel channel;

  @override
  void onInit() async {
    super.onInit();
    await get_all_songs();
    await get_all_Genre();
    await get_all_Mix();
    connectSocket();
  }

  void connectSocket() {
    channel = WebSocketChannel.connect(Uri.parse(
        "wss://familiar-undefined-enjoyably.ngrok-free.dev/ws/songs/"));
    listenSocket();
  }

  void listenSocket() {
    channel.stream.listen((event) {
      print("raw socket: $event");
      final Map<String, dynamic> data = jsonDecode(event);

      print("PARSED : $data");

      // if (data['action'] == 'create') {
      //   final Song song = Song.fromJson(data["data"]);
      //
      //   songs.insert(0, song);
      // }
      final Song song = Song.fromJson(data["data"]);
      switch (data['action']) {
        case "create":
          songs.insert(0, song);
          break;
        case "delete":
          print("delete: ${data['delete_data']}");
          songs.removeWhere((songss) => songss.id == data['delete_data'],);
          break;
        case "update":
          final index = songs.indexWhere((s)=> s.id==song.id);

          if(index !=-1){
            songs[index]=song;
          }
          break;
      }
    },
        onDone: () {
          Get.snackbar("done", "socket Closed");
        },
        onError: (e) {
          Get.snackbar("error", e.toString());
        }
    );
  }

  Future<void> get_all_songs() async {
    try {
      get_isloading(true);
      noerror();
      final result = await song_repository.get_all_song();
      songs.value = result;
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

  Future<void> get_all_Genre() async {
    try {
      get_isloading(true);
      noerror();
      final result = await genre_crud.get_genre_list();
      genres.value = result;
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }
  Future<void> get_all_Mix() async {
    try {
      get_isloading(true);
      noerror();
      final result = await filtercrud.get_filterMix();
      FullMix.value = result;
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

  void indexChange(int index,String mix) async{
    if(index == currentIndex.value) {
      currentIndex.value=-1;
      return;
    };
    currentIndex.value = index;
    await get_all_findMix(mix);
  }

  Future<void> get_all_findMix(String mix) async {
    try {
      get_isloading(true);
      noerror();
      final result = await filtercrud.get_findFilterMix(mix);
      findFullMix.value = result;
      print("mix call $findFullMix");
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

}

class get_current_song extends base_controller {
  final Song_Repository song_repository = Song_Repository();
  final current_song = Rxn<Song>();
  final RxList<Song> queue = <Song>[].obs;
  final RxList<Song> copyqueue = <Song>[].obs;
  final currentIndex = 0.obs;
  final isshuffleenabled = false.obs;
  final isReordering = false.obs;

  Future<void> setQueue(List<Song> song, int startIndex) async {
    queue.assignAll(song);
    currentIndex.value = startIndex;
    await get_current_user_pick_song(song[currentIndex.value].id);
  }

  void autoSongType(dynamic song, int Index) async {
    if (song is Song) {
      setQueue([song], Index);
    } else if (song is List<Song>) {
      setQueue(song, Index);
    }
  }

  Future<void> play_Next() async {
    if (currentIndex.value < queue.length - 1) {
      currentIndex.value++;
      get_current_user_pick_song(queue[currentIndex.value].id);
    }
  }

  Future<void> play_Previous() async {
    if (currentIndex.value > 0) {
      currentIndex.value--;
      get_current_user_pick_song(queue[currentIndex.value].id);
    }
  }

  Future<void> playNext(List<Song> song, int index,
      [bool isSongFilter = false]) async {
    if (queue.isEmpty) {
      autoSongType(song, 0);
      Future.delayed(const Duration(milliseconds: 500), () {
        Get.toNamed(App_route.full_screen_media_player_page);
      });
      return;
    }
    ;

    // 🔵 CASE 1: From queue
    if (index != -1) {
      // remove that exact item
      if (index != currentIndex.value) {
        final item = queue.removeAt(index);
        if (index < currentIndex.value) {
          currentIndex.value--;
        }
        // insert next
        queue.insert(currentIndex.value + 1, item);
        queue.refresh();

        showGlobalMessage("${song.first.title} will play next");
        return;
      }
    }

    //todo use the issongfilter to switch queue and recomemntation song

    if (isSongFilter) {
      final full_screen_media_player_controller music_player =
      Get.find<full_screen_media_player_controller>();
      music_player.songsFilter.removeWhere(
            (element) => element.id == song.first.id,
      );
      music_player.songsFilter.refresh();
    }

    queue.insertAll(currentIndex.value + 1, song);
    queue.refresh();

    showGlobalMessage("${song.first.title} will play next");
  }

  void autoplayNextDataType(dynamic songId, int index,
      [bool isSongfilter = false]) {
    if (songId is Song) {
      playNext([songId], index, isSongfilter);
    } else if (songId is List<Song>) {
      playNext(songId, index, isSongfilter);
    }
  }

  //todo use the issongfilter to switch queue and recomemntation song
  void dismissQueue(int index, [isSongFilter = false]) async {
    if (isSongFilter) {
      final full_screen_media_player_controller music_player =
      Get.find<full_screen_media_player_controller>();
      music_player.songsFilter.removeAt(index);
      music_player.songsFilter.refresh();
      return;
    }
    if (queue.length == 1) {
      Get.back();
      clear_user();
      Get.back();
      queue.value = [];
      return;
    }
    if (index == currentIndex.value && index != -1) {
      try {
        isReordering.value = false;
        currentIndex.value++;
        await get_current_user_pick_song(queue[currentIndex.value].id);
      } finally {
        isReordering.value = true;
      }
    }

    queue.removeAt(index);

    if (index < currentIndex.value) {
      currentIndex.value--;
    }
    queue.refresh();
  }

  void AddToQueue(dynamic song) {
    if (song is Song) {
      queue.add(song);
      showGlobalMessage("${song.title} Added to Queue");
    } else if (song is List<Song>) {
      queue.addAll(song);
      showGlobalMessage("Songs Added to Queue");
    }
  }

  Future<void> clear_user() async {
    current_song.value = null;
  }

  Future<void> get_current_user_pick_song(int CurrentSongId) async {
    try {
      get_isloading(true);
      noerror();
      current_song.value =
      await song_repository.retrive_user_pick_song(CurrentSongId);
    } catch (e) {
      get_error(e.toString());
    } finally {
      get_isloading(false);
    }
  }

  Future<void> selectFromQueue(int index) async {
    try {
      isReordering.value = false;
      await setQueue(queue.toList(), index);
    } finally {
      isReordering.value = true;
    }
  }

  void shuffle_on_off() {
    isshuffleenabled.value = !isshuffleenabled.value;
    if (isshuffleenabled.value) {
      copyqueue.assignAll(queue);
      queue.shuffle();
      queue.refresh();
    } else {
      queue.assignAll(copyqueue);
      queue.refresh();
    }
    int currentSong =
    queue.indexWhere((song) => song.id == current_song.value!.id);
    currentIndex.value = currentSong;
  }
}


