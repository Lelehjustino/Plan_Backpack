
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/api_data.dart';

class InformacoesGeraisController extends GetxController {
  RxList<dynamic> lista = <dynamic>[].obs;
  RxBool carregando = false.obs;

  RxString idUsuario = ''.obs;

  @override
  void onInit() {
    super.onInit();
    carregarTudo();
  }

  Future<void> carregarTudo() async {
    carregando.value = true;

    await buscarIdUsuario();

    // Aqui você pode adicionar outras chamadas de API ou lógica de carregamento de dados

    carregando.value = false;
  }

  // Buscar ID salvo
  Future<void> buscarIdUsuario() async {
    final prefs = await SharedPreferences.getInstance();

    idUsuario.value = prefs.getString('idUsuario') ?? '';
  }

  // Salvar ID do usuário
  Future<void> salvarIdUsuario(String id) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('idUsuario', id);
    idUsuario.value = id;
  }

  // Carregar informações gerais do usuário
  Future<void> carregarInformacoesGerais(String idUsuario) async {
    carregando.value = true;

    try {
      // fazer chamada à API para buscar informações gerais do usuário
    } catch (e) {
      print('Erro ao carregar informações gerais: $e');
    } finally {
      carregando.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
