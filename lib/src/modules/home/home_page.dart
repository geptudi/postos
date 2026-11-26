import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:intl/intl.dart';
import '../../models/styles.dart';
import 'home_controller.dart';
import 'models/doador_assistido_model.dart';
import 'modelsview/template_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = Modular.get<HomeController>();
  List<DoadorAssistido> assistidoList = [];
  @override
  void initState() {
    super.initState();
  }

  Future<bool> init() async {
    _controller.doadorCount.value = 0;
    final response1 = await _controller.assistidosStoreList.getDatas(
      planilha: _controller.activeTagButtom.value,
      table: "BDados",
      columnFilter: 'Condição',
      valueFilter: 'ATIVO',
    );
    final response2 = await _controller.assistidosStoreList.getDatas(
      planilha: _controller.activeTagButtom.value,
      table: "Doador",
    );
    if (response1 != null &&
        response1.isNotEmpty &&
        response2 != null &&
        response2.isNotEmpty) {
      for (int index = 0; index < response1.length; index++) {
        assistidoList.add(
          DoadorAssistido.fromList(
            response1[index],
            value2: response2[response1[index][0] - 1],
          ),
        );
        if (((response2[response1[index][0] - 1][1] ?? "") as String)
            .isNotEmpty) {
          _controller.doadorCount.value++;
        }
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: init(),
      builder: (BuildContext context, AsyncSnapshot<bool> initValue) =>
          TemplatePage(
            hasProx: null,
            isLeading: true,
            answerLenght: 1,
            header: Text(
              'Famílias • ${_controller.activeTagButtom.value}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            itens:
                (
                  HomeController controller,
                  GlobalKey<FormFieldState<List<ValueNotifier<String>>>> state,
                ) => initValue.data == true
                ? [
                    Container(
                      margin: const EdgeInsets.only(bottom: 24),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF153F3D),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Wrap(
                        spacing: 36,
                        runSpacing: 16,
                        children: [
                          _stat('Famílias cadastradas', assistidoList.length),
                          _stat(
                            'Aguardando cesta',
                            assistidoList.length -
                                _controller.doadorCount.value,
                          ),
                          _stat(
                            'Famílias apoiadas',
                            _controller.doadorCount.value,
                          ),
                        ],
                      ),
                    ),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final twoColumns = constraints.maxWidth >= 720;
                        final cardWidth = twoColumns
                            ? (constraints.maxWidth - 14) / 2
                            : constraints.maxWidth;
                        return Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: assistidoList
                              .map<Widget>(
                                (pessoa) => SizedBox(
                                  width: cardWidth,
                                  child: StreamBuilder<bool>(
                                    initialData: false,
                                    stream: pessoa.doadorStream,
                                    builder:
                                        (
                                          BuildContext context,
                                          AsyncSnapshot<bool> assistidoList,
                                        ) => row(pessoa),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    ),
                  ]
                : [
                    Center(
                      child: initValue.hasError
                          ? const Text(
                              'Não foi possível carregar as famílias. Tente novamente mais tarde.',
                            )
                          : const CircularProgressIndicator(),
                    ),
                  ],
          ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _stat(String label, int count) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.w800,
        ),
      ),
      Text(
        label,
        style: const TextStyle(color: Color(0xFFB8DAD0), fontSize: 13),
      ),
    ],
  );

  Widget row(DoadorAssistido pessoa) {
    final aux = ([pessoa.dataNascM1] + pessoa.datasNasc).map((e) {
      return e == "" ? 0 : calculateAge(DateFormat('dd/MM/yyyy').parse(e));
    }).toList();
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: pessoa.nomeDoador.isNotEmpty
            ? const Color(0xFFEAF5EE)
            : const Color(0xFFF8FAF9),
        border: Border.all(
          color: pessoa.nomeDoador.isNotEmpty
              ? const Color(0xFFB8DCC4)
              : const Color(0xFFE1EAE6),
        ),
      ),
      child: SafeArea(
        top: false,
        bottom: false,
        minimum: const EdgeInsets.all(18),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pessoa.nomeDoador.isNotEmpty
                      ? <Widget>[
                          const Text(
                            'Família adotada por:',
                            style: Styles.linhaProdutoNomeDoItem,
                          ),
                          const Padding(padding: EdgeInsets.only(top: 8)),
                          Text(
                            pessoa.nomeDoador,
                            style: const TextStyle(
                              color: Color(0xFF245B4C),
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ]
                      : <Widget>[
                          Text(
                            'Família com ${aux.length} moradores, de\n${pessoa.nomeM1}, ',
                            style: Styles.linhaProdutoNomeDoItem,
                          ),
                          const Padding(padding: EdgeInsets.only(top: 8)),
                          Text(
                            '${aux.where((e) => e < 12).length} - Crianças\n${aux.where((e) => (e >= 12 && e <= 18)).length} - Adolescente(s) e\n${aux.where((e) => e > 18).length} - Adultos\n',
                            style: Styles.linhaProdutoPrecoDoItem,
                          ),
                        ],
                ),
              ),
            ),
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () => Modular.to.pushNamed(
                'insert',
                arguments: {"assistido": pessoa},
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 30.0,
                color: Color(0xFF176A60),
                semanticLabel: 'Edit',
              ),
            ),
          ],
        ),
      ),
    );
  }

  int calculateAge(DateTime birthDate) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;
    int month1 = currentDate.month;
    int month2 = birthDate.month;
    if (month2 > month1) {
      age--;
    } else if (month1 == month2) {
      int day1 = currentDate.day;
      int day2 = birthDate.day;
      if (day2 > day1) {
        age--;
      }
    }
    return age;
  }
}
