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
}