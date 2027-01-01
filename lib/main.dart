import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:plan_b_ackpack/controller/informacoes_gerais_controller.dart';
import 'package:plan_b_ackpack/controller/views/manutencao_da_mochila_controller.dart';
import 'package:plan_b_ackpack/controller/views/meu_perfil_controller.dart';
import 'package:plan_b_ackpack/controller/views/minha_mochila_view_controller.dart';
import 'package:plan_b_ackpack/controller/views/monte_sua_mochila_controller.dart';
import 'package:plan_b_ackpack/controller/views/orcamento_inteligente_controller.dart';
import 'package:plan_b_ackpack/controller/views/riscos_da_minha_regiao_controller.dart';
import 'package:plan_b_ackpack/view/manutencao_da_mochila_view.dart';
import 'package:plan_b_ackpack/view/meu_perfil_view.dart';
import 'package:plan_b_ackpack/view/minha_mochila_view.dart';
import 'package:plan_b_ackpack/view/monte_sua_mochila_view.dart';
import 'package:plan_b_ackpack/view/orcamento_inteligente_view.dart';
import 'package:plan_b_ackpack/view/riscos_da_minha_regiao_view.dart';
import 'package:plan_b_ackpack/view/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  try {
    await dotenv.load(fileName: "arquivos.env");
  } catch (e) {
    print("Erro ao carregar env: $e");
  }

  // Controllers 
  // Get.put(ConnectivityController(), permanent: true); // UDP monitoring — deve ser o PRIMEIRO
  Get.put(InformacoesGeraisController(), permanent: true);
  Get.put(MinhaMochilaViewController(), permanent: true);
  Get.put(ManutencaoDaMochilaViewController(), permanent: true);
  Get.put(RiscosDaMinhaRegiaoViewController(), permanent: true); 
  Get.put(OrcamentoInteligenteViewController(), permanent: true); 
  Get.put(MeuPerfilViewController(), permanent: true); 
  Get.put(MonteSuaMochilaViewController(), permanent: true); 

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  //late final _LifecycleHandler _lifecycleHandler;

  @override
  void initState() {
    super.initState();
    //_lifecycleHandler = _LifecycleHandler();
    //WidgetsBinding.instance.addObserver(_lifecycleHandler);
  }

  @override
  void dispose() {
    //WidgetsBinding.instance.removeObserver(_lifecycleHandler);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plan B - Mochila de Emergência',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme:
            ColorScheme.fromSeed(
              seedColor: const Color.fromRGBO(76, 175, 80, 1),
              brightness: Brightness.light,
            ).copyWith(
              primary: const Color.fromRGBO(87, 154, 146, 1),
              onPrimary: Colors.white,
              primaryContainer: const Color.fromRGBO(87, 154, 146, 0.85),
              primaryFixed: const Color.fromARGB(255, 72, 160, 75),
              secondary: const Color.fromRGBO(173, 216, 208, 1.0),
              onSecondary: Colors.black,
              tertiary: const Color.fromRGBO(255, 216, 99, 1),
              onTertiary: const Color.fromRGBO(249, 248, 245, 1),
              tertiaryContainer: const Color.fromARGB(255, 238, 201, 91),
              surface: Colors.white,
              onSurface: Colors.black,
              error: Colors.red,
              surfaceDim: const Color.fromRGBO(155, 155, 155, 0.85),
              shadow: const Color.fromRGBO(1, 132, 152, 1),
              scrim: const Color.fromRGBO(243, 153, 48, 1),
              surfaceTint: const Color.fromARGB(193, 196, 191, 191),
              outline: const Color.fromARGB(255, 185, 93, 114),
              outlineVariant: const Color.fromRGBO(55, 55, 55, 0.843),
            ),
      ),
      initialRoute: '/splash',

      getPages: [
        GetPage(name: '/minha_mochila', page: () => MinhaMochilaView(),),
        GetPage(name: '/manutencao_da_mochila', page: () => ManutencaoDaMochilaView(),),
        GetPage(name: '/riscos_da_minha_regiao', page: () => RiscosDaMinhaRegiaoView(),),
        GetPage(name: '/orcamento_inteligente', page: () => OrcamentoInteligenteView(),),
        GetPage(name: '/meu_perfil', page: () => MeuPerfilView(),),
        GetPage(name: '/monte_sua_mochila', page: () => MonteSuaMochilaView(),),
        GetPage(name: '/splash', page: () => SplashView(),),
      ],
    );
  }
}
