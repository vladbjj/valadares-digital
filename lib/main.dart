import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ValadaresDigitalApp());
}

class ValadaresDigitalApp extends StatelessWidget {
  const ValadaresDigitalApp({super.key});

  static const Color purpleBg = Color(0xFF6F22BC);
  static const Color purpleDark = Color(0xFF4A1087);
  static const Color yellowAccent = Color(0xFFFFC700);
  static const Color yellowLight = Color(0xFFFFF3B0);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guia Comercial Valadares Digital',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purpleBg,
          primary: purpleBg,
          secondary: yellowAccent,
          surface: const Color(0xFFF9F6FC),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: purpleBg,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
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
  String _selectedCategory = 'Todos';
  String _searchQuery = '';

  Future<void> _openWhatsApp(String phone, String businessName) async {
    final message = Uri.encodeComponent('Olá! Vi o anúncio da $businessName no aplicativo Valadares Digital.');
    final url = 'https://wa.me/55$phone?text=$message';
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

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  final List<Map<String, dynamic>> _businesses = [
    {
      'name': 'Pizzaria & Forneria Ibituruna',
      'category': 'Alimentação',
      'desc': 'Pizzas artesanais, calzones e entrega rápida para toda GV.',
      'phone': '33999990001',
      'displayPhone': '(33) 99999-0001',
      'rating': '4.9',
      'icon': Icons.local_pizza,
    },
    {
      'name': 'Supermercado Central GV',
      'category': 'Mercados',
      'desc': 'Hortifruti fresco, carnes selecionadas e ofertas diárias.',
      'phone': '33999990002',
      'displayPhone': '(33) 3271-0002',
      'rating': '4.8',
      'icon': Icons.shopping_cart,
    },
    {
      'name': 'Drogaria Plantão Valadares',
      'category': 'Saúde',
      'desc': 'Medicamentos, perfumaria e tele-entrega até as 23h.',
      'phone': '33999990003',
      'displayPhone': '(33) 99999-0003',
      'rating': '4.9',
      'icon': Icons.medication,
    },
    {
      'name': 'Auto Mecânica Rio Doce',
      'category': 'Serviços',
      'desc': 'Injeção eletrônica, suspensão, freios e socorro mecânico.',
      'phone': '33999990004',
      'displayPhone': '(33) 99999-0004',
      'rating': '4.7',
      'icon': Icons.car_repair,
    },
    {
      'name': 'Boutique Ilha Fashion',
      'category': 'Comércio',
      'desc': 'Moda masculina, feminina e acessórios exclusivos.',
      'phone': '33999990005',
      'displayPhone': '(33) 99999-0005',
      'rating': '4.8',
      'icon': Icons.checkroom,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildGuideView(),
      _buildUsefulPhonesView(),
      _buildAboutView(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              decoration: const BoxDecoration(
                color: ValadaresDigitalApp.yellowAccent,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.location_on, color: ValadaresDigitalApp.purpleBg, size: 20),
            ),
            const SizedBox(width: 8),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'VALADARES DIGITAL',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5),
                ),
                Text(
                  'Guia Comercial & Cidade',
                  style: TextStyle(fontSize: 11, color: ValadaresDigitalApp.yellowLight),
                ),
              ],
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
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront, color: ValadaresDigitalApp.purpleBg),
            label: 'Guia Comercial',
          ),
          NavigationDestination(
            icon: Icon(Icons.phone_in_talk_outlined),
            selectedIcon: Icon(Icons.phone_in_talk, color: ValadaresDigitalApp.purpleBg),
            label: 'Telefones Úteis',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info, color: ValadaresDigitalApp.purpleBg),
            label: 'Anunciar',
          ),
        ],
      ),
    );
  }

  Widget _buildGuideView() {
    final filtered = _businesses.where((b) {
      final matchesCat = _selectedCategory == 'Todos' || b['category'] == _selectedCategory;
      final matchesSearch = b['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
          b['desc'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCat && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [ValadaresDigitalApp.purpleBg, ValadaresDigitalApp.purpleDark],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: ValadaresDigitalApp.yellowAccent, width: 4),
                    color: ValadaresDigitalApp.purpleBg,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.location_on, color: ValadaresDigitalApp.yellowAccent, size: 38),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Guia Comercial',
                  style: TextStyle(
                    color: ValadaresDigitalApp.yellowAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const Text(
                  'VALADARES DIGITAL',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(color: Colors.black87),
                  decoration: InputDecoration(
                    hintText: 'O que você procura em Valadares?',
                    hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                    prefixIcon: const Icon(Icons.search, color: ValadaresDigitalApp.purpleBg),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ['Todos', 'Alimentação', 'Mercados', 'Saúde', 'Serviços', 'Comércio'].map((cat) {
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: ValadaresDigitalApp.yellowAccent,
                    labelStyle: TextStyle(
                      color: isSelected ? ValadaresDigitalApp.purpleDark : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: isSelected ? ValadaresDigitalApp.yellowAccent : Colors.grey.shade300,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Empresas & Destaques (${filtered.length})',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ValadaresDigitalApp.purpleDark,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return Card(
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: ValadaresDigitalApp.yellowLight,
                            radius: 22,
                            child: Icon(item['icon'], color: ValadaresDigitalApp.purpleBg, size: 24),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'],
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: ValadaresDigitalApp.purpleBg.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item['category'],
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: ValadaresDigitalApp.purpleBg,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 2),
                              Text(
                                item['rating'],
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['desc'],
                        style: const TextStyle(color: Colors.black87, fontSize: 13),
                      ),
                      const Divider(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _callPhone(item['phone']),
                              icon: const Icon(Icons.phone, size: 16),
                              label: const Text('Ligar', style: TextStyle(fontSize: 13)),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: ValadaresDigitalApp.purpleBg,
                                side: const BorderSide(color: ValadaresDigitalApp.purpleBg),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _openWhatsApp(item['phone'], item['name']),
                              icon: const Icon(Icons.chat, size: 16),
                              label: const Text('WhatsApp', style: TextStyle(fontSize: 13)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF25D366),
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUsefulPhonesView() {
    final emergency = [
      {'title': 'SAMU', 'num': '192', 'color': Colors.red.shade700, 'icon': Icons.medical_services},
      {'title': 'Bombeiros', 'num': '193', 'color': Colors.orange.shade800, 'icon': Icons.local_fire_department},
      {'title': 'Polícia Militar', 'num': '190', 'color': Colors.blue.shade800, 'icon': Icons.local_police},
      {'title': 'SAAE Água/Esgoto', 'num': '115', 'color': Colors.teal.shade700, 'icon': Icons.water_drop},
      {'title': 'Defesa Civil', 'num': '199', 'color': Colors.amber.shade900, 'icon': Icons.warning_amber},
      {'title': 'Disque Denúncia', 'num': '181', 'color': Colors.purple.shade700, 'icon': Icons.security},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Telefones Úteis de Valadares',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ValadaresDigitalApp.purpleDark),
        ),
        const SizedBox(height: 6),
        const Text(
          'Toque em qualquer botão para discar imediatamente.',
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
          ),
          itemCount: emergency.length,
          itemBuilder: (context, idx) {
            final e = emergency[idx];
            return InkWell(
              onTap: () => _callPhone(e['num'] as String),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (e['color'] as Color).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: (e['color'] as Color).withOpacity(0.3)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(e['icon'] as IconData, color: e['color'] as Color, size: 28),
                    const SizedBox(height: 6),
                    Text(
                      e['title'] as String,
                      style: TextStyle(fontWeight: FontWeight.bold, color: e['color'] as Color, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      e['num'] as String,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: e['color'] as Color),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            leading: const Icon(Icons.account_balance, color: ValadaresDigitalApp.purpleBg),
            title: const Text('Portal da Prefeitura de GV', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Serviços municipais e notícias oficiais'),
            trailing: const Icon(Icons.open_in_new, color: ValadaresDigitalApp.purpleBg),
            onTap: () => _openUrl('https://valadares.mg.gov.br'),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [ValadaresDigitalApp.purpleBg, ValadaresDigitalApp.purpleDark],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.campaign, color: ValadaresDigitalApp.yellowAccent, size: 48),
                const SizedBox(height: 10),
                const Text(
                  'Quer sua empresa no\nValadares Digital?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Destaque seu negócio para milhares de moradores e turistas de Governador Valadares.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => _openWhatsApp('33999999999', 'Anunciar no Guia Comercial'),
                  icon: const Icon(Icons.chat),
                  label: const Text('Anunciar no WhatsApp'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ValadaresDigitalApp.yellowAccent,
                    foregroundColor: ValadaresDigitalApp.purpleDark,
                    textStyle: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Valadares Digital - O Guia Comercial da sua Cidade',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 4),
          const Text('Versão 1.0.1 • Governador Valadares - MG', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}
