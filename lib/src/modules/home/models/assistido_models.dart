import 'package:intl/intl.dart';

class Assistido {
  int ident;
  String updatedApps;
  String photoName;
  String nomeM1;
  String condicao;
  String dataNascM1;
  String estadoCivil;
  dynamic fone;
  dynamic rg;
  dynamic cpf;
  String logradouro;
  String endereco;
  dynamic numero;
  String bairro;
  String complemento;
  dynamic cep;
  String obs;
  String chamada;
  String parentescos;
  List<String> nomesMoradores;
  List<String> datasNasc;

  Assistido({
    this.ident = -1,
    this.updatedApps = "",
    required this.nomeM1,
    this.photoName = "",
    this.condicao = "ATIVO",
    this.dataNascM1 = "",
    this.estadoCivil = "Não declarado(a)",
    this.fone = "",
    this.rg = "",
    this.cpf = "",
    required this.logradouro,
    required this.endereco,
    required this.numero,
    this.bairro = "Morada Nova",
    this.complemento = "",
    this.cep = "",
    this.obs = "",
    this.chamada = "",
    this.parentescos = "",
    this.nomesMoradores = const [],
    this.datasNasc = const [],
  });

  Assistido.assistido(Assistido assistido)
    : ident = assistido.ident,
      updatedApps = assistido.updatedApps,
      nomeM1 = assistido.nomeM1,
      photoName = assistido.photoName,
      condicao = assistido.condicao,
      dataNascM1 = assistido.dataNascM1,
      estadoCivil = assistido.estadoCivil,
      fone = assistido.fone,
      rg = assistido.rg,
      cpf = assistido.cpf,
      logradouro = assistido.logradouro,
      endereco = assistido.endereco,
      numero = assistido.numero,
      bairro = assistido.bairro,
      complemento = assistido.complemento,
      cep = assistido.cep,
      obs = assistido.obs,
      chamada = assistido.chamada,
      parentescos = assistido.parentescos,
      nomesMoradores = assistido.nomesMoradores,
      datasNasc = assistido.datasNasc;

  factory Assistido.vazio() {
    return Assistido(
      nomeM1: "Nome",
      logradouro: "Rua",
      endereco: "",
      numero: "0",
    );
  }

  static String _normalizarData(String value) {
    final text = value.trim();
    final formatter = DateFormat('dd/MM/yyyy');
    if (text.isEmpty) return formatter.format(DateTime.now());

    if (RegExp(r'^\d{1,3}$').hasMatch(text)) {
      final age = int.parse(text);
      return formatter.format(DateTime(DateTime.now().year - age));
    }

    // Apps Script serializes date cells as UTC ISO strings. Keep the calendar
    // date from the sheet instead of converting it to the device time zone.
    final iso = RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(text);
    if (iso != null) {
      final date = DateTime.tryParse(
        '${iso.group(1)}-${iso.group(2)}-${iso.group(3)}',
      );
      if (date != null) return formatter.format(date);
    }

    try {
      return formatter.format(DateFormat('d/M/yyyy').parseStrict(text));
    } on FormatException {
      return formatter.format(DateTime.now());
    }
  }

  factory Assistido.fromList(List<dynamic> value) {
    final rawDates = value[20].toString().split(';');
    if (rawDates.last.trim().isEmpty) rawDates.removeLast();
    final datanasc = rawDates.map(_normalizarData).toList();

    final moradores = value[19]
        .toString()
        .split(';')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
    while (datanasc.length < moradores.length) {
      datanasc.add(_normalizarData(''));
    }

    return Assistido(
      ident: value[0] as int,
      updatedApps: value[1],
      photoName: value[2].toString(),
      nomeM1: value[3].toString(),
      condicao: value[4].toString(),
      dataNascM1: _normalizarData(value[5].toString()),
      estadoCivil: value[6].toString(),
      fone: value[7].toString(),
      rg: value[8].toString(),
      cpf: value[9].toString(),
      logradouro: value[10],
      endereco: value[11].toString(),
      numero: value[12].toString(),
      bairro: value[13].toString(),
      complemento: value[14],
      cep: value[15].toString(),
      obs: value[16].toString(),
      chamada: value[17].toString(),
      parentescos: value[18].toString(),
      nomesMoradores: moradores,
      datasNasc: datanasc,
    );
  }

  void changeItens(String? itens, dynamic datas) {
    if (itens != null && datas != null) {
      switch (itens) {
        case 'key':
          ident = datas;
          break;
        case 'Updated Apps':
          updatedApps = datas;
          break;
        case 'Morador01':
          nomeM1 = datas;
          break;
        case 'Foto':
          photoName = datas;
          break;
        case 'Condição':
          condicao = datas;
          break;
        case 'Data de Nasc':
          dataNascM1 = datas;
          break;
        case 'Estado Civil':
          estadoCivil = datas;
          break;
        case 'Telefone':
          fone = datas;
          break;
        case 'RG':
          rg = datas;
          break;
        case 'CPF':
          cpf = datas;
          break;
        case 'Logradouro':
          logradouro = datas;
          break;
        case 'Endereço':
          endereco = datas;
          break;
        case 'Nº':
          numero = datas;
          break;
        case 'Bairro':
          bairro = datas;
          break;
        case 'Complemento':
          complemento = datas;
          break;
        case 'CEP':
          cep = datas;
          break;
        case 'Obs.:':
          obs = datas;
          break;
        case 'Chamada':
          chamada = datas;
          break;
        case 'Parentescos':
          parentescos = datas;
          break;
        case 'Nomes do Moradores':
          nomesMoradores = datas;
          break;
        case 'Datas Nasc':
          datasNasc = datas;
          break;
      }
    }
  }

  List<dynamic> toList() {
    return [
      photoName,
      nomeM1,
      condicao,
      dataNascM1,
      estadoCivil,
      fone,
      rg,
      cpf,
      logradouro,
      endereco,
      numero,
      bairro,
      complemento,
      cep,
      obs,
      chamada,
      parentescos,
      nomesMoradores,
      datasNasc,
    ];
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Assistido &&
        other.ident == ident &&
        other.updatedApps == updatedApps &&
        other.photoName == photoName &&
        other.nomeM1 == nomeM1 &&
        other.dataNascM1 == dataNascM1 &&
        other.estadoCivil == estadoCivil &&
        other.fone == fone &&
        other.rg == rg &&
        other.cpf == cpf &&
        other.logradouro == logradouro &&
        other.endereco == endereco &&
        other.numero == numero &&
        other.bairro == bairro &&
        other.complemento == complemento &&
        other.cep == cep &&
        other.obs == obs &&
        other.chamada == chamada &&
        other.parentescos == parentescos &&
        other.nomesMoradores == nomesMoradores &&
        other.datasNasc == datasNasc;
  }

  @override
  int get hashCode {
    return ident.hashCode ^
        updatedApps.hashCode ^
        photoName.hashCode ^
        nomeM1.hashCode ^
        dataNascM1.hashCode ^
        estadoCivil.hashCode ^
        fone.hashCode ^
        rg.hashCode ^
        cpf.hashCode ^
        logradouro.hashCode ^
        endereco.hashCode ^
        numero.hashCode ^
        bairro.hashCode ^
        complemento.hashCode ^
        cep.hashCode ^
        obs.hashCode ^
        chamada.hashCode ^
        parentescos.hashCode ^
        nomesMoradores.hashCode ^
        datasNasc.hashCode;
  }
}
