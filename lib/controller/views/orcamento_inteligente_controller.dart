import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OrcamentoInteligenteViewController extends GetxController {
  RxList<dynamic> lista = <dynamic>[].obs;
  RxBool bool = false.obs;
  RxString String = "".obs;
  final TextEditingController textoCupomAvulsoController = TextEditingController();

  @override
  void onInit() {
    carregarTudo();
    super.onInit();
  }

  Future<void> carregarTudo() async {
    // Implement your logic to load data here
  }
}