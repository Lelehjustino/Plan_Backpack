import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SideNav extends StatelessWidget {
  final String? currentRoute;

  const SideNav({
    super.key,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      backgroundColor: colorScheme.surface,
      child: Column(
        children: [
          // Cabeçalho
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 55, 20, 25),
            color: colorScheme.primary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.backpack_outlined,
                  size: 50,
                  color: colorScheme.onPrimary,
                ),
                const SizedBox(height: 15),
                Text(
                  'Plan B',
                  style: TextStyle(
                    color: colorScheme.onPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mochila de Emergência',
                  style: TextStyle(
                    color: colorScheme.onPrimary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // Opções do menu
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 15,
              ),
              children: [
                minhaMochilaPage(currentRoute, colorScheme),
                manutencaoDaMochilaPage(currentRoute, colorScheme),
                riscosDaMinhaRegiaoPage(currentRoute, colorScheme),
                orcamentoInteligentePage(currentRoute, colorScheme),
                meuPerfilPage(currentRoute, colorScheme),
                monteSuaMochilaPage(currentRoute, colorScheme),
              ],
            ),
          ),

          // Rodapé
          Divider(color: colorScheme.outlineVariant),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              'Plan B • Sua preparação começa aqui.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // MINHA MOCHILA
  Widget minhaMochilaPage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.backpack_outlined,
        color: currentRoute == '/minha_mochila'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Minha Mochila',
        style: TextStyle(
          color: currentRoute == '/minha_mochila'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/minha_mochila',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/minha_mochila') {
          Get.offNamed('/minha_mochila');
        }
      },
    );
  }

  // MANUTENÇÃO DA MOCHILA
  Widget manutencaoDaMochilaPage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.build_outlined,
        color: currentRoute == '/manutencao_da_mochila'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Manutenção da Mochila',
        style: TextStyle(
          color: currentRoute == '/manutencao_da_mochila'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/manutencao_da_mochila',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/manutencao_da_mochila') {
          Get.offNamed('/manutencao_da_mochila');
        }
      },
    );
  }

  // RISCOS DA MINHA REGIÃO
  Widget riscosDaMinhaRegiaoPage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.warning_amber_outlined,
        color: currentRoute == '/riscos_da_minha_regiao'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Riscos da Minha Região',
        style: TextStyle(
          color: currentRoute == '/riscos_da_minha_regiao'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/riscos_da_minha_regiao',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/riscos_da_minha_regiao') {
          Get.offNamed('/riscos_da_minha_regiao');
        }
      },
    );
  }

  // ORÇAMENTO INTELIGENTE
  Widget orcamentoInteligentePage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.account_balance_wallet_outlined,
        color: currentRoute == '/orcamento_inteligente'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Orçamento Inteligente',
        style: TextStyle(
          color: currentRoute == '/orcamento_inteligente'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/orcamento_inteligente',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/orcamento_inteligente') {
          Get.offNamed('/orcamento_inteligente');
        }
      },
    );
  }

  // MEU PERFIL
  Widget meuPerfilPage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.person_outline,
        color: currentRoute == '/meu_perfil'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Meu Perfil',
        style: TextStyle(
          color: currentRoute == '/meu_perfil'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/meu_perfil',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/meu_perfil') {
          Get.offNamed('/meu_perfil');
        }
      },
    );
  }

  // MONTE SUA MOCHILA
  Widget monteSuaMochilaPage(
    String? currentRoute,
    ColorScheme colorScheme,
  ) {
    return ListTile(
      leading: Icon(
        Icons.add_box_outlined,
        color: currentRoute == '/monte_sua_mochila'
            ? colorScheme.onPrimary
            : colorScheme.onSurface,
      ),
      title: Text(
        'Monte sua Mochila',
        style: TextStyle(
          color: currentRoute == '/monte_sua_mochila'
              ? colorScheme.onPrimary
              : colorScheme.onSurface,
        ),
      ),
      selected: currentRoute == '/monte_sua_mochila',
      selectedTileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      onTap: () {
        Get.back();
        if (currentRoute != '/monte_sua_mochila') {
          Get.offNamed('/monte_sua_mochila');
        }
      },
    );
  }
}