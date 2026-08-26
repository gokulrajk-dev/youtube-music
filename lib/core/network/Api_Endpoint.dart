class Api_Endpoint {
  static const new_login = '/user_accounts/auth/google/';
  static const refresh_token = '/user_accounts/auth/token/refresh/';
  static const get_current_user = "/user_accounts/get_staff/";
  static const get_song = '/songs_app/Song_views/';
  static const get_current_id_song = '/songs_app/Song_views/';
  static const get_like_song = '/songs_app/like_views/';
  static const post_del_user_like_song = '/songs_app/like_and_unlike_views/';
  static const get_current_user_playlist = '/songs_app/playlist_views/';
  static const get_user_pic_playlist = '/songs_app/playlist_edit_views/';
  static const get_album_song = '/songs_app/album_views/';
  static const post_histroy = '/songs_app/listen_history_views_post/';
  static const get_artist = '/songs_app/artist_views/';
  static const get_genre = '/songs_app/genre_views/';
  static const post_fcm_token = '/notification/fcm-token/';
  static const quick_song = '/songs_app/demo_recommantation_song/';
  static const filter_mix = '/songs_app/filtermix_views/';


  // update playlist
  static String update_playlist(int id){
    return "/songs_app/playlist_edit_views/$id/";
  }

  // search api
  static String search_Song(String search) {
    return "/songs_app/Song_views/?search=$search";
  }

  static String search_artist(String artistSearch) {
    return '/songs_app/artist_views/?search=$artistSearch';
  }
  static String search_album(String albumSearch) {
    return '/songs_app/album_views/?search=$albumSearch';
  }

  //

  // recomentation api

  static String songFilter(String language,String genre) {
    return "/songs_app/Song_views/?language=$language&genre__genre_name=$genre";
  }
  //

  static String get_current_user_history(int page) {
    return '/songs_app/listen_history_views/?page=$page';
  }

  static String get_modity_current_song_id(int CurrentSongId) {
    return '${get_current_id_song}$CurrentSongId/';
  }

  static String get_current_user_pic_playlist(int pickPlaylistId) {
    return '${get_user_pic_playlist}$pickPlaylistId/';
  }

  static String get_user_pick_album_song(int AlbumId) {
    return '${get_album_song}$AlbumId/';
  }

  static String get_artist_song(int ArtistId) {
    return '${get_artist}$ArtistId/';
  }

//   retrieve the filtermix
  static String find_filter_mix(String Mix) {
   return '/songs_app/filtermix_views/?filter_name=$Mix';
  }

//   mix
  static String ret_mix(int id) {
    return '/songs_app/Mix_views/$id/';
  }

}
