import 'package:lista16_models/src/core/json_read.dart';
import 'package:meta/meta.dart';

/// Chaves JSON de [Video].
abstract final class VideoJsonKeys {
  static const id = 'id';
  static const title = 'title';
  static const youtubeId = 'youtubeId';
  static const position = 'position';
}

/// Vídeo do YouTube que a organização escolheu para o site mostrar no player.
///
/// Leva só o código do vídeo ([youtubeId]), nunca um endereço livre: quem mostra monta o
/// endereço do player a partir dele.
@immutable
final class Video {
  const new({
    required this.id,
    required this.title,
    required this.youtubeId,
    required this.position,
  });

  /// Lê o JSON da API; lança [FormatException] se faltar campo ou o tipo não bater.
  factory Video.fromJson(JsonMap json) => Video(
    id: readString(json, VideoJsonKeys.id),
    title: readString(json, VideoJsonKeys.title),
    youtubeId: readString(json, VideoJsonKeys.youtubeId),
    position: readInt(json, VideoJsonKeys.position),
  );

  /// Identificador (UUID v7 gerado pela API).
  final String id;

  /// Título que o site mostra, escrito pela organização.
  final String title;

  /// Código do vídeo no YouTube: o `v` de `youtube.com/watch?v=...`.
  final String youtubeId;

  /// Ordem de exibição: o menor vem primeiro e, no empate, o cadastrado por último. A API já
  /// devolve a lista nessa ordem.
  final int position;

  /// Página do vídeo no YouTube.
  String get watchUrl => 'https://www.youtube.com/watch?v=$youtubeId';

  /// JSON no formato da API.
  JsonMap toJson() => {
    VideoJsonKeys.id: id,
    VideoJsonKeys.title: title,
    VideoJsonKeys.youtubeId: youtubeId,
    VideoJsonKeys.position: position,
  };

  @override
  bool operator ==(Object other) =>
      other is Video &&
      other.id == id &&
      other.title == title &&
      other.youtubeId == youtubeId &&
      other.position == position;

  @override
  int get hashCode => Object.hash(id, title, youtubeId, position);
}
