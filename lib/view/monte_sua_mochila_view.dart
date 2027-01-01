import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/controller/views/monte_sua_mochila_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class MonteSuaMochilaView extends StatefulWidget {
  const MonteSuaMochilaView({super.key});

  @override
  State<MonteSuaMochilaView> createState() => _MonteSuaMochilaViewState();
}

class _MonteSuaMochilaViewState extends State<MonteSuaMochilaView> {

  final MonteSuaMochilaViewController monteSuaMochilaViewController = Get.find<MonteSuaMochilaViewController>();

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
        currentRoute: '/monte_sua_mochila',
      ),

      appBar: AppBar(
        title: const Text('Monte Sua Mochila'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Monte Sua Mochila',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}