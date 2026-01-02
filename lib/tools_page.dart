import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  final List<Map<String, String>> tools = const [
    {
      'name': 'VS Code',
      'description': 'L\'éditeur de code le plus populaire pour le développement moderne.',
      'icon': '💻',
      'link': 'https://code.visualstudio.com/',
      'category': 'Développement',
    },
    {
      'name': 'Android Studio',
      'description': 'L\'IDE officiel pour le développement d\'applications Android.',
      'icon': '🤖',
      'link': 'https://developer.android.com/studio',
      'category': 'Développement',
    },
    {
      'name': 'Figma',
      'description': 'Outil de design collaboratif pour créer des interfaces magnifiques.',
      'icon': '🎨',
      'link': 'https://www.figma.com/',
      'category': 'Design',
    },
    {
      'name': 'Postman',
      'description': 'Plateforme complète pour construire et tester vos APIs.',
      'icon': '🚀',
      'link': 'https://www.postman.com/',
      'category': 'API',
    },
    {
      'name': 'GitHub Desktop',
      'description': 'Interface simple pour gérer vos projets Git sans ligne de commande.',
      'icon': '🐙',
      'link': 'https://desktop.github.com/',
      'category': 'Versionnage',
    },
    {
      'name': 'MongoDB Compass',
      'description': 'Interface graphique pour explorer et gérer vos bases de données MongoDB.',
      'icon': '🍃',
      'link': 'https://www.mongodb.com/products/compass',
      'category': 'Base de données',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Outils AbouTech',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: Column(
                children: [
                  const Text(
                    'Ressources & Logiciels',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Une sélection d\'outils indispensables pour vos projets de développement et de design.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 48),
                  
                  // Utilisation d'un Wrap pour la flexibilité
                  Wrap(
                    spacing: 24,
                    runSpacing: 24,
                    alignment: WrapAlignment.center,
                    children: tools.map((tool) => _ToolCard(
                      name: tool['name']!,
                      description: tool['description']!,
                      icon: tool['icon']!,
                      link: tool['link']!,
                      category: tool['category']!,
                    )).toList(),
                  ),
                  
                  const SizedBox(height: 60),
                  
                  // Section d'aide
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.blue.withOpacity(0.1)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.help_outline, color: Colors.blue, size: 48),
                        const SizedBox(height: 16),
                        const Text(
                          'Besoin d\'un outil spécifique ?',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Si vous ne trouvez pas l\'outil dont vous avez besoin, n\'hésitez pas à nous contacter.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {}, // Action contact à définir
                          child: const Text('Nous contacter'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final String name;
  final String description;
  final String icon;
  final String link;
  final String category;

  const _ToolCard({
    required this.name,
    required this.description,
    required this.icon,
    required this.link,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => _launchURL(context, link),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          icon,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: const [
                      Text(
                        'Télécharger',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 16, color: Colors.blue),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $url';
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Impossible d\'ouvrir le lien.')),
        );
      }
    }
  }
}
