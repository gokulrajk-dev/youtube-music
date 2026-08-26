import 'package:youtube_music/data/data_module/Mix.dart';


class Filtermix {
  final int id;
  final String? name;
  final List<Mix>? mix_filter;

  Filtermix({required this.id, this.name,this.mix_filter});

  factory Filtermix.fromJson(Map<String, dynamic> json) {
    return Filtermix(
        id: json['id'] ??0,
        name: json['filter_name']?.toString(),
      mix_filter: json['mix_filter'] !=null?(json['mix_filter'] as List).map((mix) => Mix.fromJson(mix),).toList():[]
    );
  }
}
