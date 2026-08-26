import 'package:get/get.dart';
import 'package:youtube_music/module/pages/Album/album_binding.dart';
import 'package:youtube_music/module/pages/Album/album_views.dart';
import 'package:youtube_music/module/pages/Artist/artist_binding.dart';
import 'package:youtube_music/module/pages/Artist/artist_views.dart';
import 'package:youtube_music/module/pages/Mix_page/mixBindings.dart';
import 'package:youtube_music/module/pages/explore/explore_binding.dart';
import 'package:youtube_music/module/pages/explore/explore_views.dart';
import 'package:youtube_music/module/pages/history/history_binding.dart';
import 'package:youtube_music/module/pages/library/library_binding.dart';
import 'package:youtube_music/module/pages/library/library_views.dart';
import 'package:youtube_music/module/pages/main_home_page/full_screen_media_player/full_screen_media_player.dart';
import 'package:youtube_music/module/pages/main_home_page/full_screen_media_player/full_screen_player_binding.dart';
import 'package:youtube_music/module/pages/main_home_page/main_home_page_binding.dart';
import 'package:youtube_music/module/pages/profile/profile_binding.dart';
import 'package:youtube_music/module/pages/profile/profile_views.dart';
import 'package:youtube_music/module/pages/shorts/short_binding.dart';
import 'package:youtube_music/module/pages/shorts/short_views.dart';
import 'package:youtube_music/route/middleware/auth_guard.dart';

import '../app/binding/init_binding.dart';
import '../module/pages/Mix_page/mixViews.dart';
import '../module/pages/Song_search/bindings/search_binding.dart';
import '../module/pages/Song_search/views/search_views.dart';
import '../module/pages/download/download_binding.dart';
import '../module/pages/download/download_views.dart';
import '../module/pages/history/history_views.dart';
import '../module/pages/home/home_binding.dart';
import '../module/pages/home/music_home_page.dart';
import '../module/pages/like_page/like_binding.dart';
import '../module/pages/like_page/like_views.dart';
import '../module/pages/login/login_binding.dart';
import '../module/pages/login/login_page.dart';
import '../module/pages/main_home_page/Main_Home_Page.dart';
import '../module/pages/playlist_page/playlist_binding.dart';
import '../module/pages/playlist_page/playlist_view.dart';
import '../module/pages/splash_screen.dart';

class App_route {
  static const login_pag = '/login_page';
  static const splash = '/splash';
  static const main_home_pages = '/main_home_page';
  static const home_pages = '/home_page';
  static const short_page = '/short_page';
  static const explore_page = '/explore_page';
  static const library_page = '/library_page';
  static const profile_page = '/profile_page';
  static const full_screen_media_player_page = '/full_screen_media';
  static const like_page = '/like_page';
  static const download_page = '/download_page';
  static const playlist_page = '/playlist_page';
  static const album_page = '/album_page';
  static const history_page = '/history_page';
  static const artist_page = '/artist_page';
  static const search_page ='/search_page';
  static const findmix ='/mix';

  static final route = [
    GetPage(
        name: splash,
        page: () => const splash_screen(),
        bindings: [auth_binding()],
        middlewares: [auth_guard()]),
    GetPage(
        name: login_pag,
        page: () => const login_page(),
        binding: auth_binding(),
        middlewares: [auth_guard()]),
    GetPage(name: main_home_pages, page: () => const MainHomePage(), bindings: [
      Main_Home_Page_Binding(),
      Album_Binding(),
      Init_Binding(),
      Artist_Binding()
    ], middlewares: [
      auth_guard()
    ]),
    GetPage(
        name: home_pages,
        page: () => const home_page(),
        binding: home_binding(),
        middlewares: [auth_guard()]),
    GetPage(
      name: short_page,
      page: () => Shorts_Views(),
      binding: Short_Binding(),
    ),
    GetPage(
      name: explore_page,
      page: () => Explore_Views(),
      binding: Explore_Binding(),
    ),
    GetPage(
        name: library_page,
        page: () => const Library_Views(),
        binding: Library_Binding()),
    GetPage(
      name: profile_page,
      page: () => const Profile_Views(),
      binding: Profile_binding(),
      transition: Transition.downToUp,
    ),
    GetPage(
      name: full_screen_media_player_page,
      page: () => const full_screen_media_player(),
      binding: full_player_binding(),
    ),
    GetPage(name: like_page, page: () => Like_Views(), binding: Like_Binding()),
    GetPage(
        name: download_page,
        page: () => Download_Views(),
        binding: download_binding()),
    GetPage(
        name: playlist_page,
        page: () => Playlist_Views(),
        binding: Playlist_Binding()),
    GetPage(
        name: album_page, page: () => Album_Views(), binding: Album_Binding()),
    GetPage(
        name: history_page,
        page: () => History_Views(),
        binding: Histroy_Binding()),
    GetPage(name: artist_page, page: () => Artist_Views()),
    GetPage(name: search_page, page: ()=>const SearchViews(),binding: SearchSongBinding()),
    GetPage(name: findmix, page: ()=> Mix_Views(),binding: mix_binding()),
  ];
}
