import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:postos/src/models/styles.dart';
import 'package:super_sliver_list/super_sliver_list.dart';

import '../home_controller.dart';

double typeSpace(double maxWidth) {
  const tamDesejado = 1000.0;
  return ((maxWidth - tamDesejado) > 0 ? (maxWidth - tamDesejado) / 2 : 0);
}

class TemplatePage extends StatefulWidget {
  final bool? isLeading;
  final Widget? header;
  final String? hasProx;
  final int answerLenght;
  final List<Widget> Function(
    HomeController controller,
    GlobalKey<FormFieldState<List<ValueNotifier<String>>>> state,
  )
  itens;
  const TemplatePage({
    super.key,
    this.isLeading,
    required this.hasProx,
    required this.answerLenght,
    this.header,
    required this.itens,
  });

  @override
  State<TemplatePage> createState() => _TemplatePageState();
}

class _TemplatePageState extends State<TemplatePage> {
  final controller = Modular.get<HomeController>();
  final scrollController = ScrollController();
  final _formKey = GlobalKey<FormState>();
  final formFieldkey = GlobalKey<FormFieldState<List<ValueNotifier<String>>>>();
  final answerNotifier = ValueNotifier<List<ValueNotifier<String>>>([]);

  @override
  void initState() {
    super.initState();
    if (widget.answerLenght != 0) {
      controller.answerAux.value = List.generate(
        widget.answerLenght,
        (_) => ValueNotifier<String>(''),
      );
    }
  }

  @override
  void dispose() {
    if (formFieldkey.currentState != null) formFieldkey.currentState!.dispose();
    if (_formKey.currentState != null) _formKey.currentState!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //debugPrint(Modular.args.data.toString());
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double tam = typeSpace(constraints.maxWidth);
        return Container(
          color: groundColor,
          padding: EdgeInsets.only(
            left: tam + (constraints.maxWidth < 600 ? 12 : 28),
            top: constraints.maxWidth < 600 ? 12 : 28,
            right: tam + (constraints.maxWidth < 600 ? 12 : 28),
            bottom: 12,
          ),
          width: constraints.maxWidth,
          //child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.zero,
                  child: Card(
                    color: headerColor, //Colors.green,
                    elevation: 0,
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: constraints.maxWidth < 600 ? 14 : 28,
                        vertical: constraints.maxWidth < 600 ? 18 : 24,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.isLeading != null)
                            IconButton(
                              icon: const Icon(Icons.arrow_back_outlined),
                              color: Colors.white,
                              onPressed: () {
                                Modular.to.pop();
                              },
                            ),
                          if (widget.header != null)
                            Flexible(child: widget.header!),
                        ],
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Card(
                    color: Colors.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(top: 14, bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                      side: const BorderSide(color: Color(0xFFE0EBE7)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(
                        constraints.maxWidth < 600 ? 18 : 30,
                      ),
                      child: Form(
                        key: _formKey,
                        onChanged: () {
                          if (_formKey.currentState!.validate()) {
                            List<ValueNotifier<String>> answer =
                                formFieldkey.currentState!.value!;
                            answerNotifier.value = answer;
                          } else {
                            answerNotifier.value = [];
                          }
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: FormField<List<ValueNotifier<String>>>(
                          key: formFieldkey,
                          initialValue: controller.answerAux.value,
                          validator: (List<ValueNotifier<String>>? value) {
                            if (value == null) {
                              return 'Por favor responda todas as questões';
                            } else {
                              final count = value
                                  .where((item) => item.value != "")
                                  .length;
                              if (count != value.length) {
                                return 'Por favor responda todas as questões';
                              }
                            }
                            return (null);
                          },
                          builder:
                              (
                                FormFieldState<List<ValueNotifier<String>>>
                                state,
                              ) {
                                List<Widget> itens = widget.itens(
                                  controller,
                                  formFieldkey,
                                );
                                return SuperListView.builder(
                                  //shrinkWrap: true,
                                  itemCount: itens.length,
                                  itemBuilder:
                                      (BuildContext context, int index) =>
                                          itens[index],
                                );
                              },
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Spacer(flex: 1),
                    if (widget.hasProx != null)
                      Container(
                        padding: const EdgeInsets.only(bottom: 5),
                        alignment: Alignment.bottomRight,
                        child: _proximaButton(widget.hasProx!),
                      ),
                  ],
                ),
              ],
            ),
            //),
          ),
        );
      },
    );
  }

  Widget _proximaButton(String prox) {
    return ValueListenableBuilder<List<ValueNotifier<String>>>(
      valueListenable: answerNotifier,
      builder:
          (
            BuildContext context,
            List<ValueNotifier<String>> resp,
            Widget? child,
          ) => ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: headerColor,
              disabledBackgroundColor: const Color(0xFFDCE8E4),

              foregroundColor: Colors.white,
              disabledForegroundColor: Colors.blueGrey,

              shadowColor: Colors.black, //specify the button's elevation color
              elevation: 0,
              textStyle: const TextStyle(
                fontFamily: 'roboto',
              ), //specify the button's text TextStyle

              minimumSize: const Size(180, 50),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35.0),
              ),
              enabledMouseCursor: MouseCursor.defer,
              disabledMouseCursor: MouseCursor.uncontrolled,
              visualDensity: const VisualDensity(
                horizontal: 1.0,
                vertical: 1.0,
              ),
              tapTargetSize: MaterialTapTargetSize.padded,
              animationDuration: const Duration(milliseconds: 100),
              enableFeedback: true, //to set the feedback to true or false
              alignment:
                  Alignment.bottomCenter, //set the button's child Alignment
            ),
            /*ButtonStyle(
          fixedSize: MaterialStateProperty.all<Size>(const Size(170, 40)),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                  side: const BorderSide(color: Colors.white))),
        ),*/
            onPressed: resp.isEmpty ? null : () => Modular.to.pushNamed(prox),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 10,
                    top: 5,
                    right: 10,
                    bottom: 5,
                  ), //apply padding to all four sides
                  child: Text(
                    "Próxima",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      height: 1.0,
                      //color: Colors.white,
                      shadows: resp.isEmpty
                          ? null
                          : <Shadow>[
                              const Shadow(
                                offset: Offset(2.0, 2.0),
                                blurRadius: 1.0,
                                color: Color.fromARGB(255, 0, 0, 0),
                              ),
                            ],
                    ),
                  ),
                ),
                const Icon(Icons.arrow_forward),
              ],
            ),
          ),
    );
  }
}
