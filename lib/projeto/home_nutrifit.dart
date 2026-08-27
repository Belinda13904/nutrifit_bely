import 'package:flutter/material.dart';
import 'package:nutrifit_bely/styles/app_styles.dart';

class HomeNutriFitPage extends StatelessWidget {
  const HomeNutriFitPage({super.key});

  // =========================
  // SERVIÇOS
  // =========================

  static const List<String> servicos = [
    'Consulta Nutricional',
    'Plano Alimentar Personalizado',
    'Acompanhamento Semanal',
    'Bioimpedância',
    'Receitas Fit',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.fundo,

      // =========================
      // MENU LATERAL
      // =========================

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: AppStyles.verdeMedio,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/image/nutrifit.png',
                    height: 65,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'NutriFit',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // INÍCIO
            ListTile(
              leading: const Icon(
                Icons.home_outlined,
                color: AppStyles.verdeMedio,
              ),
              title: const Text(
                'Início',
                style: AppStyles.servico,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // PERFIL
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppStyles.verdeMedio,
              ),
              title: const Text(
                'Meu Perfil',
                style: AppStyles.servico,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // SERVIÇOS
            ListTile(
              leading: const Icon(
                Icons.restaurant_menu,
                color: AppStyles.verdeMedio,
              ),
              title: const Text(
                'Serviços',
                style: AppStyles.servico,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            // RECEITAS
            ListTile(
              leading: const Icon(
                Icons.menu_book_outlined,
                color: AppStyles.verdeMedio,
              ),
              title: const Text(
                'Receitas Fit',
                style: AppStyles.servico,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Divider(),

            // CONFIGURAÇÕES
            ListTile(
              leading: const Icon(
                Icons.settings_outlined,
                color: AppStyles.verdeMedio,
              ),
              title: const Text(
                'Configurações',
                style: AppStyles.servico,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // =========================
      // APP BAR
      // =========================

      appBar: AppBar(
        backgroundColor: AppStyles.verdeMedio,
        elevation: 0,

        title: const Text(
          'NutriFit',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      // =========================
      // CONTEÚDO
      // =========================

      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildBanner(),

          const SizedBox(height: 25),

          _buildTituloServicos(),

          const SizedBox(height: 10),

          ...servicos.map(
                (servico) => _buildServico(servico),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  // =========================
  // BANNER
  // =========================

  Widget _buildBanner() {
    return Container(
      height: 500,
      width: double.infinity,

      decoration: const BoxDecoration(
        color: AppStyles.verdeMedio,

        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(35),
          bottomRight: Radius.circular(35),
        ),
      ),

      child: Stack(
        children: [
          // =========================
          // CÍRCULO SUPERIOR
          // =========================

          Positioned(
            top: -60,
            right: -60,

            child: Container(
              width: 190,
              height: 190,

              decoration: BoxDecoration(
                color: AppStyles.verdeClaro.withValues(
                  alpha: 0.35,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // =========================
          // CÍRCULO INFERIOR
          // =========================

          Positioned(
            bottom: -50,
            left: -50,

            child: Container(
              width: 150,
              height: 150,

              decoration: BoxDecoration(
                color: AppStyles.verdeClaro.withValues(
                  alpha: 0.20,
                ),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // =========================
          // CONTEÚDO CENTRAL
          // =========================

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // LOGO
                Image.asset(
                  'assets/image/nutrifit.png',
                  height: 80,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 15),

                // =========================
                // IMAGEM DA COMIDA
                // =========================

                Container(
                  width: 280,
                  height: 210,
                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: 0.15,
                        ),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),

                      child: Image.asset(
                        'assets/image/prato_fit.png',
                        width: 260,
                        height: 190,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // FRASE
                // =========================

                const Text(
                  'Alimentação equilibrada,\n'
                      'vida em movimento.',
                  textAlign: TextAlign.center,
                  style: AppStyles.frase,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // TÍTULO DOS SERVIÇOS
  // =========================

  Widget _buildTituloServicos() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 5,
      ),

      child: const Column(
        children: [
          Text(
            'Nossos Serviços',
            style: AppStyles.tituloServicos,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 6),

          Text(
            'Cuidamos da sua saúde de forma completa.',
            style: AppStyles.subtitulo,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // =========================
  // CARD DE SERVIÇO
  // =========================

  Widget _buildServico(String nomeServico) {
    return Container(
      margin: const EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 12,
      ),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: AppStyles.verdeClaro,
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          // =========================
          // ÍCONE VERDE
          // FUNDO BRANCO
          // =========================

          Container(
            width: 52,
            height: 52,

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(16),

              border: Border.all(
                color: AppStyles.verdeClaro,
                width: 1,
              ),
            ),

            child: const Center(
              child: Icon(
                Icons.restaurant,
                color: AppStyles.verdeMedio,
                size: 26,
              ),
            ),
          ),

          const SizedBox(width: 15),

          // =========================
          // NOME
          // =========================

          Expanded(
            child: Text(
              nomeServico,
              style: AppStyles.servico,
            ),
          ),

          const SizedBox(width: 10),

          // =========================
          // SETA VERDE
          // FUNDO BRANCO
          // =========================

          Container(
            width: 35,
            height: 35,

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(10),

              border: Border.all(
                color: AppStyles.verdeClaro,
                width: 1,
              ),
            ),

            child: const Center(
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppStyles.verdeMedio,
              ),
            ),
          ),
        ],
      ),
    );
  }
}