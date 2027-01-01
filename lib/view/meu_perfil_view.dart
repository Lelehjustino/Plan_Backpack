import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/meu_perfil_controller.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class MeuPerfilView extends StatefulWidget {
  const MeuPerfilView({super.key});

  @override
  State<MeuPerfilView> createState() => _MeuPerfilViewState();
}

class _MeuPerfilViewState extends State<MeuPerfilView> {

  // final MeuPerfilViewController meuPerfilViewController = Get.find<MeuPerfilViewController>();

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
        currentRoute: '/meu_perfil',
      ),

      appBar: AppBar(
        title: Text('Meu Perfil'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Meu Perfil',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}