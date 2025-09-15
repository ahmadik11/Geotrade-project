import 'package:flutter/material.dart';

class MineralDetailPage extends StatelessWidget {
  final String mineralName;

  const MineralDetailPage({super.key, required this.mineralName});

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    // Get detailed data for the mineral
    final Map<String, dynamic> mineralData = _getMineralData(mineralName);

    return Scaffold(
      appBar: AppBar(
        title: Text(mineralName),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Two Image Cards
            Row(
              children:
                  mineralData['images'].map<Widget>((imgPath) {
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.grey[300],
                          image: DecorationImage(
                            image: AssetImage(imgPath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 16),

            // Mineral Name & Description
            Text(
              mineralData['name'],
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              mineralData['description'],
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: dark ? Colors.white70 : Colors.black87,
              ),
            ),
            const SizedBox(height: 16),

            // Grid of Info Cards
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children:
                  mineralData['details'].map<Widget>((detail) {
                    return SizedBox(
                      width: (MediaQuery.of(context).size.width - 48) / 2,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: dark ? Colors.grey[900] : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: (detail['shadowColor'] as Color)
                                  .withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detail['title'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: dark ? Colors.white : Colors.black,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              detail['content'],
                              style: TextStyle(
                                fontSize: 12,
                                color: dark ? Colors.white70 : Colors.black87,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),

            const SizedBox(height: 16),

            // Locations
            Text(
              "Locations Found",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            ...mineralData['locations'].map<Widget>((loc) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, size: 18),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        loc,
                        style: TextStyle(
                          fontSize: 14,
                          color: dark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  // 🌟 Centralized mineral data with images and shadow colors
  Map<String, dynamic> _getMineralData(String name) {
    // Metallic minerals shadow colors
    final metallicShadows = {
      'Gold': Colors.amber,
      'Tin': Colors.grey,
      'Iron': Colors.red.shade900,
      'Lead': Colors.blueGrey,
      'Zinc': Colors.blue,
      'Copper': Colors.orange.shade900,
      'Chromite': Colors.deepPurple,
    };

    // Non-metallic minerals shadow colors
    final nonMetallicShadows = {
      'Limestone': Colors.brown.shade200,
      'Gypsum': Colors.white,
      'Barite': Colors.lightBlue.shade100,
      'Kaolin': Colors.grey.shade200,
      'Feldspar': Colors.orange.shade200,
      'Phosphate': Colors.green.shade300,
      'Salt': Colors.blue.shade100,
    };

    // Central image map
    final mineralImages = {
      'Gold': ['images/Gold1.jpg', 'images/gold2.jpg'],
      'Tin': ['assets/images/tin1.jpg', 'assets/images/tin2.jpg'],
      'Iron': ['assets/images/iron1.jpg', 'assets/images/iron2.jpg'],
      'Lead': ['assets/images/lead1.jpg', 'assets/images/lead2.jpg'],
      'Zinc': ['assets/images/zinc1.jpg', 'assets/images/zinc2.jpg'],
      'Copper': ['assets/images/copper1.jpg', 'assets/images/copper2.jpg'],
      'Chromite': [
        'assets/images/chromite1.jpg',
        'assets/images/chromite2.jpg',
      ],
      'Limestone': [
        'assets/images/limestone1.jpg',
        'assets/images/limestone2.jpg',
      ],
      'Gypsum': ['assets/images/gypsum1.jpg', 'assets/images/gypsum2.jpg'],
      'Barite': ['assets/images/barite1.jpg', 'assets/images/barite2.jpg'],
      'Kaolin': ['assets/images/kaolin1.jpg', 'assets/images/kaolin2.jpg'],
      'Feldspar': [
        'assets/images/feldspar1.jpg',
        'assets/images/feldspar2.jpg',
      ],
      'Phosphate': [
        'assets/images/phosphate1.jpg',
        'assets/images/phosphate2.jpg',
      ],
      'Salt': ['assets/images/salt1.jpg', 'assets/images/salt2.jpg'],
    };

    final allMinerals = {
      'Gold': {
        'name': 'Gold',
        'description':
            'Gold is a precious metal used for jewelry, electronics, and currency.',
        'images': mineralImages['Gold']!,
        'details': [
          {
            'title': 'Discovery',
            'content':
                'Gold mining in Nigeria dates back to early 20th century.',
            'shadowColor': metallicShadows['Gold']!,
          },
          {
            'title': 'Production',
            'content':
                'Gold is mined using both underground and surface mining techniques.',
            'shadowColor': metallicShadows['Gold']!,
          },
          {
            'title': 'Major States',
            'content': 'Osun, Zamfara, Kebbi, Niger.',
            'shadowColor': metallicShadows['Gold']!,
          },
          {
            'title': 'Industrial Use',
            'content':
                'Jewelry, electronics, investment, currency, and ornamental purposes.',
            'shadowColor': metallicShadows['Gold']!,
          },
          {
            'title': 'Economic Impact',
            'content':
                'Gold contributes significantly to local economies and export.',
            'shadowColor': metallicShadows['Gold']!,
          },
          {
            'title': 'Historical Note',
            'content':
                'Gold has been mined in Nigeria since the 1900s, and played a key role in trade.',
            'shadowColor': metallicShadows['Gold']!,
          },
        ],
        'locations': [
          'Kebbi – Bin Yauri',
          'Osun – Ilesha',
          'Kaduna – Birnin Gwari',
          'Niger – Minna',
        ],
      },
      // 🔹 Add other minerals here
    };

    return allMinerals[name] ??
        {
          'name': name,
          'description': 'Details will be added soon.',
          'images':
              mineralImages[name] ??
              [
                'assets/images/default_mineral.jpg',
                'assets/images/default_mineral.jpg',
              ],
          'details': [
            {
              'title': 'Info',
              'content': 'Information coming soon.',
              'shadowColor': Colors.grey,
            },
          ],
          'locations': ['Coming soon...'],
        };
  }
}
