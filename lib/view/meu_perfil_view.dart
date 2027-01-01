
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plan_b_ackpack/controller/views/meu_perfil_controller.dart';
import 'package:plan_b_ackpack/widgets/side_nav.dart';

class MeuPerfilView extends StatefulWidget {
  const MeuPerfilView({super.key});

  @override
  State<MeuPerfilView> createState() => _MeuPerfilViewState();
}

class _MeuPerfilViewState extends State<MeuPerfilView> {
  final MeuPerfilViewController meuPerfilViewController = Get.find<MeuPerfilViewController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      drawer: SideNav(
        currentRoute: '/meu_perfil',
      ),

      appBar: AppBar(
        title: const Text('Meu Perfil'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),

      body: Obx(() {
        if (meuPerfilViewController.carregando.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Título
              Text(
                'Informações pessoais',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Mantenha seus dados atualizados para personalizar sua preparação.',
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),

              const SizedBox(height: 24),

              // Nome
              TextField(
                controller: meuPerfilViewController.nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome completo',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // E-mail
              TextField(
                controller: meuPerfilViewController.emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              // Informações da família
              Text(
                'Informações da família',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Quantidade de pessoas
              Text(
                'Quantas pessoas serão consideradas na mochila?',
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 10),

              Obx(() => Row(
                children: [
                  IconButton(
                    onPressed: meuPerfilViewController.quantidadePessoas.value > 1
                        ? () => meuPerfilViewController.quantidadePessoas.value--
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),

                  Text(
                    '${meuPerfilViewController.quantidadePessoas.value}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      meuPerfilViewController.quantidadePessoas.value++;
                    },
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              )),

              const SizedBox(height: 12),

              // Crianças
              Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Há crianças na família?'),
                value: meuPerfilViewController.possuiCriancas.value,
                onChanged: (value) {
                  meuPerfilViewController.possuiCriancas.value = value;
                },
              )),

              // Idosos
              Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Há idosos na família?'),
                value: meuPerfilViewController.possuiIdosos.value,
                onChanged: (value) {
                  meuPerfilViewController.possuiIdosos.value = value;
                },
              )),

              // Animais
              Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Possui animais de estimação?'),
                value: meuPerfilViewController.possuiAnimais.value,
                onChanged: (value) {
                  meuPerfilViewController.possuiAnimais.value = value;
                },
              )),

              const SizedBox(height: 24),

              // Necessidades especiais
              Text(
                'Necessidades especiais',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: meuPerfilViewController.necessidadesEspeciaisController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Descreva medicamentos, necessidades de mobilidade, alergias ou outras informações importantes.',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),

              const SizedBox(height: 30),

              // Botão salvar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    meuPerfilViewController.salvarPerfil();
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Salvar informações'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        );
      }),
    );
  }
}
