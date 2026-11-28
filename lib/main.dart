import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ValadaresDigitalApp());
}

class ValadaresDigitalApp extends StatelessWidget {
  const ValadaresDigitalApp({super.key});

  static const Color purplePrimary = Color(0xFF5B1484);
  static const Color purpleDark = Color(0xFF380854);
  static const Color yellowAccent = Color(0xFFFFD600);
  static const Color yellowLight = Color(0xFFFFF59D);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Valadares Digital',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purplePrimary,
          primary: purplePrimary,
          secondary: yellowAccent,
          surface: const Color(0xFFFBF8FD),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: purplePrimary,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 2,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _callPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildHomeView(),
      _buildServicesView(),
      _buildTourismView(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: ValadaresDigitalApp.yellowAccent,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.location_city, color: ValadaresDigitalApp.purplePrimary, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'Valadares Digital',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        indicatorColor: ValadaresDigitalApp.yellowAccent,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: ValadaresDigitalApp.purplePrimary),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.miscellaneous_services_outlined),
            selectedIcon: Icon(Icons.miscellaneous_services, color: ValadaresDigitalApp.purplePrimary),
            label: 'Serviços',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore, color: ValadaresDigitalApp.purplePrimary),
            label: 'Turismo',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner de Boas-vindas
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [ValadaresDigitalApp.purplePrimary, ValadaresDigitalApp.purpleDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: ValadaresDigitalApp.yellowAccent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'PORTAL OFICIAL DO CIDADÃO',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: ValadaresDigitalApp.purpleDark,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Governador Valadares\nna palma da sua mão',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Acesse serviços públicos, telefones de emergência e informações rápidas da cidade.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Seção de Emergência
          const Text(
            'Telefones de Emergência',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ValadaresDigitalApp.purpleDark),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildEmergencyButton(
                  title: 'SAMU',
                  number: '192',
                  icon: Icons.medical_services,
                  color: Colors.red.shade700,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildEmergencyButton(
                  title: 'Bombeiros',
                  number: '193',
                  icon: Icons.local_fire_department,
                  color: Colors.orange.shade800,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildEmergencyButton(
                  title: 'Polícia',
                  number: '190',
                  icon: Icons.local_police,
                  color: Colors.blue.shade800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Acesso Rápido
          const Text(
            'Destaques Rápidos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ValadaresDigitalApp.purpleDark),
          ),
          const SizedBox(height: 12),
          _buildQuickActionCard(
            title: 'SAAE Valadares',
            subtitle: '2ª via de conta, vazamentos e atendimento',
            icon: Icons.water_drop,
            actionText: 'Ligar 115',
            onTap: () => _callPhone('115'),
          ),
          const SizedBox(height: 10),
          _buildQuickActionCard(
            title: 'Prefeitura de Gov. Valadares',
            subtitle: 'Notícias oficiais, diário e decretos',
            icon: Icons.account_balance,
            actionText: 'Acessar Site',
            onTap: () => _openUrl('https://valadares.mg.gov.br'),
          ),
          const SizedBox(height: 10),
          _buildQuickActionCard(
            title: 'Defesa Civil Municipal',
            subtitle: 'Plantão para alertas de chuva e apoio',
            icon: Icons.warning_amber_rounded,
            actionText: 'Ligar 199',
            onTap: () => _callPhone('199'),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Serviços e Utilidade Pública',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ValadaresDigitalApp.purpleDark),
        ),
        const SizedBox(height: 6),
        const Text(
          'Principais canais e órgãos públicos de Governador Valadares',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        _buildServiceTile(
          title: 'SAAE - Serviço Autônomo de Água e Esgoto',
          phone: '115',
          webUrl: 'https://saaegv.com.br',
          icon: Icons.water_drop,
        ),
        _buildServiceTile(
          title: 'Disque Denúncia Unificado',
          phone: '181',
          icon: Icons.security,
        ),
        _buildServiceTile(
          title: 'PROCON Valadares',
          phone: '3332729700',
          displayPhone: '(33) 3272-9700',
          icon: Icons.gavel,
        ),
        _buildServiceTile(
          title: 'Hospital Municipal de Valadares',
          phone: '3332711800',
          displayPhone: '(33) 3271-1800',
          icon: Icons.local_hospital,
        ),
        _buildServiceTile(
          title: 'Secretaria Municipal de Saúde',
          phone: '3332718000',
          displayPhone: '(33) 3271-8000',
          icon: Icons.health_and_safety,
        ),
      ],
    );
  }

  Widget _buildTourismView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Conheça Valadares',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ValadaresDigitalApp.purpleDark),
        ),
        const SizedBox(height: 6),
        const Text(
          'A Capital Mundial do Voo Livre e seus pontos marcantes',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        _buildTouristSpotCard(
          name: 'Pico da Ibituruna',
          category: 'Voo Livre & Mirante',
          elevation: '1.123 metros de altitude',
          description:
              'Cartão-postal da cidade, famoso mundialmente pela prática de voo livre (asa-delta e parapente), com vista 360º de toda a região.',
          icon: Icons.landscape,
        ),
        const SizedBox(height: 12),
        _buildTouristSpotCard(
          name: 'Ilha dos Araújos',
          category: 'Lazer e Esportes',
          elevation: 'Circuito de caminhada de 4,5 km',
          description:
              'Ponto de encontro tradicional cercado pelo Rio Doce, ideal para corridas, caminhadas, pedaladas e gastronomia local.',
          icon: Icons.directions_run,
        ),
        const SizedBox(height: 12),
        _buildTouristSpotCard(
          name: 'Praça dos Pioneiros',
          category: 'Cultura e Eventos',
          elevation: 'Centro da Cidade',
          description:
              'Espaço central de convivência, feiras artesanais, eventos culturais e apresentações ao ar livre.',
          icon: Icons.park,
        ),
      ],
    );
  }

  Widget _buildEmergencyButton({
    required String title,
    required String number,
    required IconData icon,
    required Color color,
  }) {
    return InkWell(
      onTap: () => _callPhone(number),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 13)),
            Text(number, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String actionText,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: ValadaresDigitalApp.yellowLight,
          child: Icon(icon, color: ValadaresDigitalApp.purplePrimary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: FilledButton.tonal(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: ValadaresDigitalApp.purplePrimary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          child: Text(actionText, style: const TextStyle(fontSize: 12)),
        ),
      ),
    );
  }

  Widget _buildServiceTile({
    required String title,
    required String phone,
    String? displayPhone,
    String? webUrl,
    required IconData icon,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: ValadaresDigitalApp.yellowLight,
              child: Icon(icon, color: ValadaresDigitalApp.purplePrimary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(displayPhone ?? phone, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.phone, color: ValadaresDigitalApp.purplePrimary),
              onPressed: () => _callPhone(phone),
            ),
            if (webUrl != null)
              IconButton(
                icon: const Icon(Icons.open_in_new, color: ValadaresDigitalApp.purplePrimary),
                onPressed: () => _openUrl(webUrl),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTouristSpotCard({
    required String name,
    required String category,
    required String elevation,
    required String description,
    required IconData icon,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: ValadaresDigitalApp.purplePrimary,
                  child: Icon(icon, color: ValadaresDigitalApp.yellowAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(category, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: ValadaresDigitalApp.yellowLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    elevation,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: ValadaresDigitalApp.purpleDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(description, style: const TextStyle(color: Colors.black87, fontSize: 13, height: 1.3)),
          ],
        ),
      ),
    );
  }
}
