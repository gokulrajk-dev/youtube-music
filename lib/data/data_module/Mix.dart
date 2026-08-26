import 'package:youtube_music/data/data_module/filterMix.dart';
import 'package:youtube_music/data/data_module/song_module.dart';

class Mix {
  final int id;
  final String? name;
  final String? description;
  final String? image;
  final List<Song>? song;
  final Filtermix? filtermix;

  Mix({required this.id,
    this.name,
    this.description,
    this.image,
    this.song,
    this.filtermix});

  factory Mix.fromJson(Map<String, dynamic> json) {
    return Mix(id: json['id'] ??0,
        name: json['name']?.toString(),
        description: json['description']?.toString(),
        image: json['image']?.toString(),
        song: json['songs'] !=null ? (json['songs'] as List).map((e) => Song.fromJson(e),).toList():[],
        filtermix: json['filtermix'] !=null ? Filtermix.fromJson(json['filtermix']):null,
    );
  }
}
