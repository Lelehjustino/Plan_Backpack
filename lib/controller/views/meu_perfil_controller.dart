import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MeuPerfilViewController extends GetxController {
  // Identificação
  RxString idUsuario = ''.obs;

  // Campos de texto
  final nomeController = TextEditingController();
  final emailController = TextEditingController();

  final necessidadesEspeciaisController = TextEditingController();

  // Informações do perfil
  RxString regiao = ''.obs;
  RxInt quantidadePessoas = 1.obs;

  RxBool possuiCriancas = false.obs;
  RxBool possuiIdosos = false.obs;
  RxBool possuiAnimais = false.obs;

  // Estado da página
  RxBool carregando = true.obs;
  RxBool editando = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarTudo();
  }

  Future<void> carregarTudo() async {
    carregando.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();

      idUsuario.value = prefs.getString('idUsuario') ?? '';

      if (idUsuario.value.isEmpty) {
        // Novo usuário: formulário vazio.
        editando.value = false;
      } else {
        // Usuário existente: buscar dados na API.
        editando.value = true;

        // Implementaremos a consulta à API aqui.
      }
    } catch (e) {
      print('Erro ao carregar perfil: $e');
    } finally {
      carregando.value = false;
    }
  }

  Future<void> salvarPerfil() async {
    carregando.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();

      // Salvar ID do usuário
      await prefs.setString('idUsuario', idUsuario.value);

      // Aqui você pode adicionar a lógica para salvar os dados na API.

      Get.snackbar(
        'Sucesso',
        'Informações salvas com sucesso!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print('Erro ao salvar perfil: $e');
      Get.snackbar(
        'Erro',
        'Falha ao salvar informações. Tente novamente.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      carregando.value = false;
    }
  }

  @override
  void onClose() {
    nomeController.dispose();
    emailController.dispose();
    necessidadesEspeciaisController.dispose();
    super.onClose();
  }
}