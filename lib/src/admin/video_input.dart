/// Chaves do corpo com que o painel cria e edita um vídeo.
///
/// O painel manda o link do YouTube como a pessoa colou ([url]). Quem tira dele o código que
/// vai no `Video` é o servidor.
abstract final class VideoInputJsonKeys {
  static const title = 'title';
  static const url = 'url';
  static const position = 'position';
}
