import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'home_controller.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  final controller = Modular.get<HomeController>();
  bool _loadingPostos = true;
  bool _postError = false;

  static const postos = [
    ('Fabiano de Cristo', Icons.favorite_outline, Color(0xFFEF9D73)),
    ('Eurípedes Barsanulfo', Icons.auto_awesome_outlined, Color(0xFF9AD0C2)),
    ('Mãe Zeferina', Icons.wb_sunny_outlined, Color(0xFFF2C66D)),
    ('Simão Pedro', Icons.spa_outlined, Color(0xFFAEB8F0)),
  ];

  @override
  void initState() {
    super.initState();
    _loadPostos();
  }

  Future<void> _loadPostos() async {
    setState(() {
      _loadingPostos = true;
      _postError = false;
    });
    try {
      await controller.init();
      if (mounted) setState(() => _loadingPostos = false);
    } catch (_) {
      if (mounted) {
        setState(() {
          _loadingPostos = false;
          _postError = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F4),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final narrow = constraints.maxWidth < 850;
            final mobile = constraints.maxWidth < 560;
            return SingleChildScrollView(
              padding: EdgeInsets.all(mobile ? 16 : 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1280),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF153F3D),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.volunteer_activism_outlined,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Cestas de Natal',
                              style: TextStyle(
                                color: Color(0xFF153F3D),
                                fontWeight: FontWeight.w800,
                                fontSize: 19,
                              ),
                            ),
                          ),
                          if (!mobile)
                            TextButton.icon(
                              onPressed: () => Modular.to.pushNamed('youtube'),
                              icon: const Icon(Icons.play_circle_outline),
                              label: const Text('Como funciona'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      if (narrow) ...[
                        _hero(mobile),
                        const SizedBox(height: 20),
                        _selection(mobile),
                      ] else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _hero(false)),
                            const SizedBox(width: 24),
                            Expanded(flex: 6, child: _selection(false)),
                          ],
                        ),
                      const SizedBox(height: 24),
                      const Center(
                        child: Text(
                          'Uma cesta. Uma família. Um Natal diferente.',
                          style: TextStyle(color: Color(0xFF6E827C)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _hero(bool mobile) {
    return Container(
      constraints: BoxConstraints(minHeight: mobile ? 300 : 550),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF153F3D),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -95,
            top: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                color: Color(0xFF276B60),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 35,
            bottom: -105,
            child: Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                color: Color(0xFF20534E),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(mobile ? 28 : 44),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SOLIDARIEDADE EM MOVIMENTO',
                  style: TextStyle(
                    color: Color(0xFFA9E0CC),
                    letterSpacing: 2,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: mobile ? 22 : 68),
                Text(
                  'O Natal fica maior quando a gente compartilha.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: mobile ? 34 : 48,
                    height: 1.08,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.5,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Escolha um posto, conheça as famílias e ajude a levar uma cesta de Natal até elas.',
                  style: TextStyle(
                    color: Color(0xFFD3E6DF),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                OutlinedButton.icon(
                  onPressed: () => Modular.to.pushNamed('youtube'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFF8FC6B2)),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Veja como funciona'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _selection(bool mobile) {
    return Container(
      padding: EdgeInsets.all(mobile ? 22 : 34),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE2EBE6)),
      ),
      child: ValueListenableBuilder<String>(
        valueListenable: controller.activeTagButtom,
        builder: (context, selected, _) {
          final posto = controller.getPosto(selected);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '01 / ESCOLHA UM POSTO',
                style: TextStyle(
                  color: Color(0xFF2D8571),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Por onde vamos começar?',
                style: TextStyle(
                  fontSize: 30,
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF183E3A),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Selecione o posto que deseja apoiar.',
                style: TextStyle(color: Color(0xFF6B8179)),
              ),
              const SizedBox(height: 22),
              ...postos.map((item) {
                final active = selected == item.$1;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: active
                        ? const Color(0xFFEAF5EF)
                        : const Color(0xFFF8FAF8),
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => controller.activeTagButtom.value = item.$1,
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: active
                                ? const Color(0xFF2D8571)
                                : const Color(0xFFE4ECE7),
                            width: active ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: item.$3.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.$2,
                                color: const Color(0xFF183E3A),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                item.$1,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Icon(
                              active ? Icons.check_circle : Icons.arrow_forward,
                              color: active
                                  ? const Color(0xFF2D8571)
                                  : const Color(0xFF8FA49B),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (_loadingPostos)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: LinearProgressIndicator(),
                ),
              if (_postError)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: OutlinedButton.icon(
                    onPressed: _loadPostos,
                    icon: const Icon(Icons.refresh),
                    label: const Text(
                      'Não foi possível carregar os postos. Tentar novamente',
                    ),
                  ),
                ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: selected.isEmpty || _loadingPostos || _postError
                    ? const SizedBox.shrink()
                    : Container(
                        key: ValueKey(selected),
                        width: double.infinity,
                        margin: const EdgeInsets.only(top: 12),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F7F3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFD7E8DE)),
                        ),
                        child: SelectionArea(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'INFORMAÇÕES DO POSTO',
                                style: TextStyle(
                                  color: Color(0xFF176A60),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.3,
                                ),
                              ),
                              const SizedBox(height: 18),
                              _detailRow(
                                Icons.location_on_outlined,
                                'Onde entregar',
                                '${posto.endereco}\n${posto.bairro}',
                              ),
                              const Divider(height: 28),
                              _detailRow(
                                Icons.call_outlined,
                                'Coordenadores e telefones',
                                [posto.coordenador1, posto.coordenador2]
                                    .where((line) => line.trim().isNotEmpty)
                                    .join('\n'),
                              ),
                              const Divider(height: 28),
                              _detailRow(
                                Icons.calendar_month_outlined,
                                'Dia e horário da entrega',
                                posto.entrega,
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: selected.isEmpty || _loadingPostos || _postError
                      ? null
                      : () => Modular.to.pushNamed('home'),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Ver famílias deste posto'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF176A60),
                    padding: const EdgeInsets.symmetric(vertical: 19),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _detailRow(IconData icon, String title, String content) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: const Color(0xFF176A60), size: 21),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF31564B),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                content,
                style: const TextStyle(
                  color: Color(0xFF183E3A),
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
