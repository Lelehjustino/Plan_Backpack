import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class MinhaMochilaView extends StatefulWidget {
  const MinhaMochilaView({super.key});

  @override
  State<MinhaMochilaView> createState() => _MinhaMochilaViewState();
}

class _MinhaMochilaViewState extends State<MinhaMochilaView> {

  final MinhaMochilaViewController minhaMochilaViewController = Get.find<MinhaMochilaViewController>();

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
        currentRoute: '/minha_mochila',
      ),

      appBar: AppBar(
        title: const Text('Minha Mochila'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Center(
        child: Text(
          'Minha Mochila',
          style: TextStyle(
            color: colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}