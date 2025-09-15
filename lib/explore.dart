import 'package:flutter/material.dart';
import 'minerals.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> categories = [
    {
      'title': 'Metallic Minerals',
      'desc':
          'Explore Nigeria’s rich metallic resources like gold, tin, and iron ore.',
      'category': 'Metallic',
    },
    {
      'title': 'Non-Metallic Minerals',
      'desc': 'Discover industrial and precious non-metallic minerals.',
      'category': 'Non-Metallic',
    },
  ];

  final List<String> quickStats = [
    'Nigeria is rich in over 40 different mineral resources.',
    'Gold deposits are found in several states, including Osun and Zamfara.',
    'Coal once powered much of Nigeria’s early industrial growth.',
    'Tin mining played a big role in Nigeria’s economy in the 20th century.',
    'Limestone is a key raw material in cement production.',
    'Nigeria has one of the largest deposits of bitumen in the world.',
    'Gypsum deposits are used in plaster and fertilizer industries.',
    'Lead-Zinc ores are major exports from states like Ebonyi.',
    'Nigeria’s solid minerals sector contributes to job creation.',
    'Marble and granite are widely used in construction.',
    'Uranium reserves exist in some northern states.',
    'Nigeria’s mining history dates back to 1903 with coal discovery.',
  ];

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    final Color gold = Theme.of(context).primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Minerals'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              dark ? const Color(0xFF070707) : const Color(0xFFF7F7F8),
              dark ? const Color(0xFF111111) : const Color(0xFFEFEFF1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 18),

                // 🔥 Swipable Metallic / Non-Metallic Cards
                SizedBox(
                  height: 300,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      return _categoryCard(
                        context: context,
                        title: item['title']!,
                        description: item['desc']!,
                        dark: dark,
                        gold: gold,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (_) =>
                                      MineralsPage(category: item['category']!),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // 🔥 Arrows + Page Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 20,
                        color: gold.withOpacity(0.7),
                      ),
                      onPressed: () {
                        if (_currentPage > 0) {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                    ...List.generate(
                      categories.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 12 : 8,
                        height: _currentPage == index ? 12 : 8,
                        decoration: BoxDecoration(
                          color:
                              _currentPage == index
                                  ? gold
                                  : gold.withOpacity(0.4),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        size: 20,
                        color: gold.withOpacity(0.7),
                      ),
                      onPressed: () {
                        if (_currentPage < categories.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 🔥 Quick Stats Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Stats',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: gold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...quickStats.map(
                        (fact) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                dark
                                    ? Colors.grey.shade900
                                    : Colors.grey.shade50,
                                dark ? Colors.black : Colors.grey.shade200,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: gold.withOpacity(0.25)),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    dark
                                        ? Colors.black26
                                        : Colors.grey.withOpacity(0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 18,
                                color: gold.withOpacity(0.9),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  fact,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color:
                                        dark ? Colors.white70 : Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // 🔥 Info Card
                _infoCard(
                  context: context,
                  dark: dark,
                  gold: gold,
                  title: 'Nigeria’s Mineral Wealth',
                  content:
                      'Nigeria is endowed with a vast array of mineral resources located throughout the country. From gold and coal to limestone and zinc, these resources drive both local and international trade opportunities. With better exploration and investments, Nigeria’s solid minerals sector can significantly boost the economy.',
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryCard({
    required BuildContext context,
    required String title,
    required String description,
    required bool dark,
    required Color gold,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                gold.withOpacity(0.2),
                dark ? Colors.black87 : Colors.grey.shade200,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: gold.withOpacity(0.4), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: gold.withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 1,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.category, size: 40, color: gold),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: dark ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: dark ? Colors.white70 : Colors.black87,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required BuildContext context,
    required bool dark,
    required Color gold,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              dark ? Colors.black87 : Colors.grey.shade100,
              dark ? Colors.black54 : Colors.white,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: gold.withOpacity(0.2)),
          boxShadow: [
            BoxShadow(
              color: dark ? Colors.black45 : Colors.grey.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: gold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: TextStyle(
                fontSize: 14,
                color: dark ? Colors.white70 : Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
