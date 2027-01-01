import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/manutencao_da_mochila_controller.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class ManutencaoDaMochilaView extends StatefulWidget {
  const ManutencaoDaMochilaView({super.key});

  @override
  State<ManutencaoDaMochilaView> createState() => _ManutencaoDaMochilaViewState();
}

class _ManutencaoDaMochilaViewState extends State<ManutencaoDaMochilaView> {

  final ManutencaoDaMochilaViewController manutencaoDaMochilaViewController = Get.find<ManutencaoDaMochilaViewController>();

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
        currentRoute: '/manutencao_da_mochila',
      ),

      appBar: AppBar(
        title: const Text('Manutenção da Mochila'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Manutenção da Mochila',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}