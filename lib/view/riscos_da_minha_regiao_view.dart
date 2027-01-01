import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/controller/views/riscos_da_minha_regiao_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class RiscosDaMinhaRegiaoView extends StatefulWidget {
  const RiscosDaMinhaRegiaoView({super.key});

  @override
  State<RiscosDaMinhaRegiaoView> createState() => _RiscosDaMinhaRegiaoViewState();
}

class _RiscosDaMinhaRegiaoViewState extends State<RiscosDaMinhaRegiaoView> {

  final RiscosDaMinhaRegiaoViewController riscosDaMinhaRegiaoViewController = Get.find<RiscosDaMinhaRegiaoViewController>();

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
        currentRoute: '/riscos_da_minha_regiao',
      ),

      appBar: AppBar(
        title: const Text('Riscos da Minha Região'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Riscos da Minha Região',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}