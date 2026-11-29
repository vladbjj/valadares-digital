import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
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

  // Configuração do Banner do AdMob
  BannerAd? _bannerAd;
  bool _isBannerAdLoaded = false;
  final String _adUnitId = 'ca-app-pub-3016178863457047/9339305449';

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isBannerAdLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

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

  // 1 Notícia, 1 Ponto Turístico e 1 Bairro em Destaque
  final List<Map<String, dynamic>> _cityHighlights = [
    {
      'type': 'NOTÍCIA',
      'typeColor': Colors.blue.shade700,
      'title': 'Campeonato Internacional de Voo Livre no Pico da Ibituruna',
      'date': 'Atualizado hoje • Esportes e Turismo',
      'summary':
          'Governador Valadares volta a ser o centro mundial do voo livre. Pilotos de mais de 15 países colorem os céus da cidade nesta semana.',
      'image':
          'https://images.unsplash.com/photo-1506015391300-4802dc74de2e?w=800&q=80',
      'fullText':
          'Governador Valadares, conhecida mundialmente como a Capital Mundial do Voo Livre, sedia nesta semana mais uma edição épica do campeonato de parapente e asa-delta.\n\n'
          'As térmicas perfeitas da região proporcionam voos de longa distância que encantam atletas e turistas. A rampa do Pico da Ibituruna conta com estrutura renovada para receber o público, área de alimentação e ponto de observação privilegiado.\n\n'
          'O evento movimenta a rede hoteleira, restaurantes e o comércio local de toda a região do Vale do Rio Doce.',
      'location': 'Pico da Ibituruna, Gov. Valadares - MG',
      'hasMap': true,
    },
    {
      'type': 'PONTO TURÍSTICO',
      'typeColor': Colors.orange.shade800,
      'title': 'Pico da Ibituruna: 1.123m de Altitude e Vista Panorâmica',
      'date': 'Cartão-Postal Oficial de Valadares',
      'summary':
          'A imponente montanha de pedra negra que domina o horizonte de Valadares. Conheça as rampas de voo, a capela e o mirante 360º.',
      'image':
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=800&q=80',
      'fullText':
          'O Pico da Ibituruna é o maior símbolo de Governador Valadares. Elevando-se a 1.123 metros acima do nível do mar, a formação rochosa de granito atrai aventureiros, praticantes de trekking e turistas em busca de um pôr do sol inesquecível.\n\n'
          'No topo do Ibituruna, os visitantes encontram:\n'
          '• Rampas Sul e Norte de decolagem de voo livre;\n'
          '• Capela de Nossa Senhora das Graças;\n'
          '• Mirantes com vista panorâmica do Rio Doce e de toda a malha urbana;\n'
          '• Quiosques com lanches, água de coco e artesanato local.\n\n'
          'Dica: O acesso é feito por estrada asfaltada e pavimentada, acessível para carros, motos e ciclistas.',
      'location': 'Pico da Ibituruna, Gov. Valadares - MG',
      'hasMap': true,
    },
    {
      'type': 'BAIRRO EM DESTAQUE',
      'typeColor': Colors.teal.shade700,
      'title': 'Ilha dos Araújos: Lazer, Esportes e Gastronomia à Beira do Rio Doce',
      'date': 'Bairro Nobre e Ponto de Encontro',
      'summary':
          'Cercada pelo Rio Doce, a Ilha possui um circuito de calçadão de 4,5 km para caminhadas, ciclovia arborizada e os melhores bistrôs da cidade.',
      'image':
          'https://images.unsplash.com/photo-1519331379826-f10be5486c6f?w=800&q=80',
      'fullText':
          'A Ilha dos Araújos é um dos bairros mais charmosos e procurados de Governador Valadares. Totalmente cercada pelas águas do Rio Doce e conectada à cidade por duas pontes, a Ilha oferece uma atmosfera única de tranquilidade e lazer.\n\n'
          'Principais atrativos da Ilha dos Araújos:\n'
          '• Calçadão de 4,5 km: diariamente centenas de pessoas praticam corridas, caminhadas e pedaladas com vista para o Ibituruna;\n'
          '• Polo Gastronômico: bares aconchegantes, pizzarias gourmet, cafeterias e sorveterias tradicionais;\n'
          '• Arborização e Praças: ruas planas, seguras e bem iluminadas, perfeitas para passeios em família e com pets;\n'
          '• Vida Comunitária: comércio próprio completo com padarias artesanais, academias e estúdios.',
      'location': 'Ilha dos Araújos, Gov. Valadares - MG',
      'hasMap': true,
    },
  ];

  // Lista dos 5 Anúncios Comerciais Destaques
  final List<Map<String, dynamic>> _businesses = [
    {
      'name': 'Pizzaria & Forneria Ibituruna',
      'category': 'Alimentação',
      'desc': 'Pizzas artesanais ao forno a lenha, calzones e entrega rápida para toda GV.',
      'about':
          'A Pizzaria & Forneria Ibituruna é referência gastronômica em Governador Valadares. Trabalhamos com fermentação natural, ingredientes nobres e fornos a lenha tradicionais. Ambiente climatizado com espaço kids e delivery pontual em todos os bairros.',
      'address': 'Av. Brasil, 2850 - Centro, Gov. Valadares - MG',
      'hours': 'Terça a Domingo: 18h às 23h30',
      'phone': '33999990001',
      'displayPhone': '(33) 99999-0001',
      'rating': '4.9',
      'reviews': '142 avaliações',
      'icon': Icons.local_pizza,
      'images': [
        'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800&q=80',
        'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=800&q=80',
        'https://images.unsplash.com/photo-1590947132387-155cc02f3212?w=800&q=80',
        'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800&q=80',
        'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&q=80',
      ],
    },
    {
      'name': 'Supermercado Central GV',
      'category': 'Mercados',
      'desc': 'Hortifruti fresquinho da região, açougue com carnes nobres e ofertas diárias.',
      'about':
          'Com mais de 15 anos de tradição em Valadares, o Supermercado Central oferece a melhor seleção de produtos regionais e importados. Padaria própria com pães quentinhos a toda hora, adega completa e estacionamento coberto gratuito para clientes.',
      'address': 'Rua Peçanha, 620 - Centro, Gov. Valadares - MG',
      'hours': 'Segunda a Sábado: 07h às 21h • Domingo: 08h às 13h',
      'phone': '33999990002',
      'displayPhone': '(33) 3271-0002',
      'rating': '4.8',
      'reviews': '98 avaliações',
      'icon': Icons.shopping_cart,
      'images': [
        'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=800&q=80',
        'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800&q=80',
        'https://images.unsplash.com/photo-1583258292688-d0213dc5a3a8?w=800&q=80',
        'https://images.unsplash.com/photo-1608686207856-001b95cf60ca?w=800&q=80',
        'https://images.unsplash.com/photo-1506617420156-8e4536971650?w=800&q=80',
      ],
    },
    {
      'name': 'Drogaria Plantão Valadares',
      'category': 'Saúde',
      'desc': 'Medicamentos com desconto, dermocosméticos e tele-entrega expressa.',
      'about':
          'Farmácia de plantão dedicada ao cuidado e saúde da sua família em Gov. Valadares. Ampla linha de medicamentos genéricos com descontos de até 70%, perfumaria, vacinas, testes rápidos e atendimento farmacêutico humanizado.',
      'address': 'Av. Minas Gerais, 1420 - Nossa Senhora das Graças, Gov. Valadares - MG',
      'hours': 'Aberto Todos os Dias: 07h às 23h30',
      'phone': '33999990003',
      'displayPhone': '(33) 99999-0003',
      'rating': '4.9',
      'reviews': '210 avaliações',
      'icon': Icons.medication,
      'images': [
        'https://images.unsplash.com/photo-1586015555751-63bb77f4322a?w=800&q=80',
        'https://images.unsplash.com/photo-1631549916768-4119b2e5f926?w=800&q=80',
        'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=800&q=80',
        'https://images.unsplash.com/photo-1607613009820-a29f7bb81c04?w=800&q=80',
        'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=800&q=80',
      ],
    },
    {
      'name': 'Auto Mecânica Rio Doce',
      'category': 'Serviços',
      'desc': 'Injeção eletrônica computadorizada, suspensão, freios e socorro 24h.',
      'about':
          'Centro automotivo multimarcas com equipe técnica qualificada e equipamentos de diagnóstico de última geração. Revisão preventiva, troca de óleo, alinhamento 3D, balanceamento e socorro mecânico em qualquer ponto da cidade.',
      'address': 'Rua Marechal Floriano, 1890 - Esplanada, Gov. Valadares - MG',
      'hours': 'Segunda a Sexta: 07h30 às 18h • Sábado: 08h às 12h',
      'phone': '33999990004',
      'displayPhone': '(33) 99999-0004',
      'rating': '4.7',
      'reviews': '76 avaliações',
      'icon': Icons.car_repair,
      'images': [
        'https://images.unsplash.com/photo-1486006920555-c77dce18193b?w=800&q=80',
        'https://images.unsplash.com/photo-1619642751034-765dfdf7c58e?w=800&q=80',
        'https://images.unsplash.com/photo-1580273916550-e323be2ae537?w=800&q=80',
        'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800&q=80',
        'https://images.unsplash.com/photo-1487754180451-c456f719a1fc?w=800&q=80',
      ],
    },
    {
      'name': 'Boutique Ilha Fashion',
      'category': 'Comércio',
      'desc': 'Moda masculina e feminina, calçados e acessórios das melhores marcas.',
      'about':
          'Localizada no charmoso bairro Ilha dos Araújos, a Ilha Fashion traz coleções atuais de moda casual, fitness e praia. Atendimento personalizado com consultoria de estilo e parcelamento em até 6x sem juros.',
      'address': 'Rua 21, 340 - Ilha dos Araújos, Gov. Valadares - MG',
      'hours': 'Segunda a Sexta: 09h às 19h • Sábado: 09h às 14h',
      'phone': '33999990005',
      'displayPhone': '(33) 99999-0005',
      'rating': '4.8',
      'reviews': '115 avaliações',
      'icon': Icons.checkroom,
      'images': [
        'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800&q=80',
        'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800&q=80',
        'https://images.unsplash.com/photo-1445205170230-053b83016050?w=800&q=80',
        'https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?w=800&q=80',
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=800&q=80',
      ],
    },
  ];

  void _openHighlightDetail(Map<String, dynamic> item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HighlightDetailPage(item: item),
      ),
    );
  }

  void _openBusinessDetails(Map<String, dynamic> business) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BusinessDetailPage(business: business),
      ),
    );
  }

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

      // BARRA INFERIOR COM BANNER DO ADMOB EMBUTIDO
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Exibe o Banner do AdMob se carregado
          if (_isBannerAdLoaded && _bannerAd != null)
            Container(
              color: Colors.white,
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              alignment: Alignment.center,
              child: AdWidget(ad: _bannerAd!),
            ),

          NavigationBar(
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
                icon: Icon(Icons.campaign_outlined),
                selectedIcon: Icon(Icons.campaign, color: ValadaresDigitalApp.purpleBg),
                label: 'Anunciar',
              ),
            ],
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
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: ValadaresDigitalApp.yellowAccent, width: 3.5),
                    color: ValadaresDigitalApp.purpleBg,
                  ),
                  child: const Center(
                    child: Icon(Icons.location_on, color: ValadaresDigitalApp.yellowAccent, size: 36),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Guia Comercial',
                  style: TextStyle(
                    color: ValadaresDigitalApp.yellowAccent,
                    fontSize: 15,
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
          const SizedBox(height: 18),

          // DESTAQUES DE VALADARES
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.star, color: ValadaresDigitalApp.yellowAccent, size: 22),
                    SizedBox(width: 6),
                    Text(
                      'Destaques de Valadares',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: ValadaresDigitalApp.purpleDark,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Toque para ler',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: _cityHighlights.length,
              itemBuilder: (context, idx) {
                final item = _cityHighlights[idx];
                return Container(
                  width: 290,
                  margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  child: InkWell(
                    onTap: () => _openHighlightDetail(item),
                    borderRadius: BorderRadius.circular(16),
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                            child: Stack(
                              children: [
                                Image.network(
                                  item['image'] as String,
                                  height: 125,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                    height: 125,
                                    color: Colors.grey.shade300,
                                    child: const Icon(Icons.image, size: 40, color: Colors.grey),
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  left: 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: item['typeColor'] as Color,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      item['type'] as String,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    height: 1.25,
                                    color: ValadaresDigitalApp.purpleDark,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['summary'] as String,
                                  style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 18),

          // GUIA COMERCIAL & EMPRESAS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.storefront, color: ValadaresDigitalApp.purpleBg, size: 22),
                    SizedBox(width: 6),
                    Text(
                      'Guia Comercial & Empresas',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: ValadaresDigitalApp.purpleDark,
                      ),
                    ),
                  ],
                ),
                Text(
                  '(${filtered.length})',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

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
          const SizedBox(height: 8),

          ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return InkWell(
                onTap: () => _openBusinessDetails(item),
                borderRadius: BorderRadius.circular(16),
                child: Card(
                  elevation: 1,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: Stack(
                          children: [
                            Image.network(
                              (item['images'] as List<String>)[0],
                              height: 140,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                height: 140,
                                color: ValadaresDigitalApp.purpleBg.withOpacity(0.1),
                                child: const Center(
                                  child: Icon(Icons.store, size: 50, color: ValadaresDigitalApp.purpleBg),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.7),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.photo_library, color: Colors.white, size: 14),
                                    SizedBox(width: 4),
                                    Text('5 Fotos', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 10,
                              left: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: ValadaresDigitalApp.yellowAccent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item['category'],
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: ValadaresDigitalApp.purpleDark,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    item['name'],
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                            const SizedBox(height: 4),
                            Text(
                              item['desc'],
                              style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    item['address'],
                                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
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

// TELA DETALHADA: NOTÍCIA, PONTO TURÍSTICO E BAIRRO
class HighlightDetailPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const HighlightDetailPage({super.key, required this.item});

  Future<void> _openMap(String location, String title) async {
    final query = Uri.encodeComponent('$title, $location');
    final mapUrl = 'https://www.google.com/maps/search/?api=1&query=$query';
    final uri = Uri.parse(mapUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasMap = item['hasMap'] == true && item['location'] != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          item['type'] as String,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  item['image'] as String,
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 240,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image, size: 60, color: Colors.grey),
                  ),
                ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: item['typeColor'] as Color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item['type'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['date'] as String,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['title'] as String,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: ValadaresDigitalApp.purpleDark,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item['fullText'] as String,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (hasMap) ...[
                    Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  backgroundColor: ValadaresDigitalApp.purpleBg,
                                  radius: 16,
                                  child: Icon(Icons.location_on, color: ValadaresDigitalApp.yellowAccent, size: 18),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    item['location'] as String,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () => _openMap(item['location'] as String, item['title'] as String),
                                icon: const Icon(Icons.directions, color: ValadaresDigitalApp.purpleDark),
                                label: const Text(
                                  'COMO CHEGAR NO LOCAL (GOOGLE MAPS)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: ValadaresDigitalApp.purpleDark,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ValadaresDigitalApp.yellowAccent,
                                  padding: const EdgeInsets.symmetric(vertical: 11),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// TELA DETALHADA DO ANÚNCIO COMERCIAL
class BusinessDetailPage extends StatefulWidget {
  final Map<String, dynamic> business;

  const BusinessDetailPage({super.key, required this.business});

  @override
  State<BusinessDetailPage> createState() => _BusinessDetailPageState();
}

class _BusinessDetailPageState extends State<BusinessDetailPage> {
  int _currentImageIndex = 0;

  Future<void> _openMaps(String address, String name) async {
    final query = Uri.encodeComponent('$name, $address');
    final mapUrl = 'https://www.google.com/maps/search/?api=1&query=$query';
    final uri = Uri.parse(mapUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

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

  @override
  Widget build(BuildContext context) {
    final b = widget.business;
    final List<String> images = List<String>.from(b['images'] ?? []);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          b['name'],
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 250,
                  child: PageView.builder(
                    itemCount: images.length,
                    onPageChanged: (idx) => setState(() => _currentImageIndex = idx),
                    itemBuilder: (context, idx) {
                      return Image.network(
                        images[idx],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentImageIndex + 1} / ${images.length} fotos',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: Colors.grey.shade100,
              child: Row(
                children: List.generate(images.length, (idx) {
                  final isSelected = _currentImageIndex == idx;
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isSelected ? ValadaresDigitalApp.purpleBg : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(images[idx], fit: BoxFit.cover),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: ValadaresDigitalApp.yellowAccent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          b['category'],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: ValadaresDigitalApp.purpleDark,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            b['rating'],
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '(${b['reviews'] ?? ''})',
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    b['name'],
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: ValadaresDigitalApp.purpleDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Sobre o Estabelecimento',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    b['about'] ?? b['desc'],
                    style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.45),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: ValadaresDigitalApp.yellowLight.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ValadaresDigitalApp.yellowAccent.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, color: ValadaresDigitalApp.purpleDark, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Horário de Atendimento',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: ValadaresDigitalApp.purpleDark),
                              ),
                              Text(
                                b['hours'] ?? 'Consulte por telefone',
                                style: const TextStyle(fontSize: 13, color: Colors.black87),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Localização & Endereço',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CircleAvatar(
                                backgroundColor: ValadaresDigitalApp.purpleBg,
                                radius: 18,
                                child: Icon(Icons.location_on, color: ValadaresDigitalApp.yellowAccent, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      b['address'],
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      'Governador Valadares - MG',
                                      style: TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _openMaps(b['address'], b['name']),
                              icon: const Icon(Icons.directions, color: ValadaresDigitalApp.purpleDark),
                              label: const Text(
                                'COMO CHEGAR (ABRIR NO MAPA)',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: ValadaresDigitalApp.purpleDark,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ValadaresDigitalApp.yellowAccent,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _callPhone(b['phone']),
                icon: const Icon(Icons.phone),
                label: const Text('LIGAR'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ValadaresDigitalApp.purpleBg,
                  side: const BorderSide(color: ValadaresDigitalApp.purpleBg, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () => _openWhatsApp(b['phone'], b['name']),
                icon: const Icon(Icons.chat),
                label: const Text('WHATSAPP'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
