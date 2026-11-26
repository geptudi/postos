import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'models/posto_model.dart';
import 'repositories/assistido_gsheet_repository.dart';

class HomeController {
  final ValueNotifier<bool> isExpanded = ValueNotifier<bool>(false);
  bool showControls = true;
  bool wasPlaying = false;
  bool isFullScreem = false;
  bool isChange = false;

  /// Contador de doadores exibido na UI
  final doadorCount = ValueNotifier<int>(0);

  /// Respostas do questionário (TemplatePage)
  final answer = ValueNotifier<List<String>>([]);

  /// Lista auxiliar usada nos campos de seleção dinâmica
  final answerAux = ValueNotifier<List<ValueNotifier<String>>>([]);

  /// Posto selecionado pelo usuário
  final activeTagButtom = ValueNotifier<String>("");

  /// Dados publicados separadamente do aplicativo no GitHub Pages.
  Map<String, PostoModel> postos = {};

  /// Repositório do Google Sheets
  late final AssistidoRemoteStorageRepository assistidosStoreList;

  HomeController({AssistidoRemoteStorageRepository? assistidosStoreList}) {
    this.assistidosStoreList =
        assistidosStoreList ?? Modular.get<AssistidoRemoteStorageRepository>();
  }

  /// Inicialização geral: carrega os postos e o repositório remoto.
  Future<bool> init() async {
    await loadPostos();
    await assistidosStoreList.init();
    return true;
  }

  /// No navegador, busca o arquivo publicado a cada abertura da página.
  Future<void> loadPostos() async {
    final String content;
    if (kIsWeb) {
      final uri = Uri.base
          .resolve('postos.txt')
          .replace(
            queryParameters: {
              'ts': DateTime.now().millisecondsSinceEpoch.toString(),
            },
          );
      final response = await Dio().getUri<String>(
        uri,
        options: Options(
          responseType: ResponseType.plain,
          headers: {'Cache-Control': 'no-cache'},
        ),
      );
      content = response.data ?? '';
    } else {
      content = await rootBundle.loadString('web/postos.txt');
    }
    postos = _parsePostos(content);
  }

  Map<String, PostoModel> _parsePostos(String content) {
    final entries = <String, Map<String, String>>{};
    String? section;
    var lineNumber = 0;
    for (final rawLine in const LineSplitter().convert(content)) {
      lineNumber++;
      final line = rawLine.trim();
      if (line.isEmpty || line.startsWith('#')) continue;
      if (line.startsWith('[') && line.endsWith(']')) {
        section = line.substring(1, line.length - 1).trim();
        if (section.isEmpty || entries.containsKey(section)) {
          throw FormatException('Seção inválida na linha $lineNumber');
        }
        entries[section] = <String, String>{};
        continue;
      }
      final separator = line.indexOf('=');
      if (section == null || separator < 1) {
        throw FormatException('Campo inválido na linha $lineNumber');
      }
      entries[section]![line.substring(0, separator).trim()] = line
          .substring(separator + 1)
          .trim();
    }

    if (entries.isEmpty) throw const FormatException('Nenhum posto encontrado');
    for (final name in [
      'Fabiano de Cristo',
      'Eurípedes Barsanulfo',
      'Mãe Zeferina',
      'Simão Pedro',
    ]) {
      if (!entries.containsKey(name)) {
        throw FormatException('Posto não encontrado: $name');
      }
    }
    return entries.map((name, fields) {
      for (final key in ['endereco', 'bairro', 'coordenador1', 'entrega']) {
        if (fields[key]?.isNotEmpty != true) {
          throw FormatException('Falta $key no posto $name');
        }
      }
      return MapEntry(
        name,
        PostoModel(
          endereco: fields['endereco']!,
          bairro: fields['bairro']!,
          coordenador1: fields['coordenador1']!,
          coordenador2: fields['coordenador2'] ?? '',
          entrega: fields['entrega']!,
        ),
      );
    });
  }

  /// Recupera um posto específico de forma segura
  PostoModel getPosto(String key) {
    return postos[key] ??
        const PostoModel(
          endereco: "",
          bairro: "",
          coordenador1: "",
          coordenador2: "",
          entrega: "",
        );
  }

  /// Libera recursos
  void dispose() {
    doadorCount.dispose();
    answer.dispose();
    activeTagButtom.dispose();
    for (final v in answerAux.value) {
      v.dispose();
    }
  }
}
