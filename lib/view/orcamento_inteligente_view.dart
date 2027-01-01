import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/controller/views/orcamento_inteligente_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class OrcamentoInteligenteView extends StatefulWidget {
  const OrcamentoInteligenteView({super.key});

  @override
  State<OrcamentoInteligenteView> createState() => _OrcamentoInteligenteViewState();
}

class _OrcamentoInteligenteViewState extends State<OrcamentoInteligenteView> {

  // final OrcamentoInteligenteViewController orcamentoInteligenteViewController = Get.find<OrcamentoInteligenteViewController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      resizeToAvoidBottomInset: false,

      drawer: SideNav(
        currentRoute: '/orcamento_inteligente',
      ),

      appBar: AppBar(
        title: const Text('Orcamento Inteligente'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Orcamento Inteligente',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}