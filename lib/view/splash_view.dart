import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:plan_b_ackpack/controller/informacoes_gerais_controller.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  final InformacoesGeraisController informacoesController = Get.find<InformacoesGeraisController>();

  @override
  void initState() {
    navegacaoInteligente();
    super.initState();
  }

  Future<void> navegacaoInteligente() async {

    await informacoesController.buscarIdUsuario();

    if (informacoesController.idUsuario.value.isNotEmpty){
      // carregar informações do usuário
      await carregarInformacoesGeraisUsuario();
      Get.offNamed('/minha_mochila');
    } else {
      // usuário não logado, redirecionar para a tela de login ou perfil
      Get.offNamed('/meu_perfil');
    }
  }

  Future<void> carregarInformacoesGeraisUsuario() async {
    await informacoesController.carregarInformacoesGerais(informacoesController.idUsuario.value);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.primary,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Ícone do aplicativo
              Icon(
                Icons.backpack_outlined,
                size: 90,
                color: colorScheme.onPrimary,
              ),

              const SizedBox(height: 24),

              // Nome do aplicativo
              Text(
                'Plan B ackpack',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onPrimary,
                ),
              ),

              const SizedBox(height: 10),

              // Descrição
              Text(
                'Sua preparação começa antes da emergência.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: colorScheme.onPrimary.withValues(alpha: 0.85),
                ),
              ),

              const SizedBox(height: 55),

              // Carregamento
              SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: colorScheme.onPrimary,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Carregando...',
                style: TextStyle(
                  fontSize: 14,
                  color: colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}