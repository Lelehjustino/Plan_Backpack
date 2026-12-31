
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';


class MinhaMochilaView extends StatelessWidget {
  const MinhaMochilaView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      resizeToAvoidBottomInset: false,

      drawer: SideNav(
        currentRoute: '/minha_mochila',
      ),

      appBar: AppBar(
        title: Text('Minha Mochila'),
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
