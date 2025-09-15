// dashboard.dart
import 'package:flutter/material.dart';
import 'explore.dart';
import 'store_page.dart';
import 'admin_login.dart';
// 👇 Import InfoPage
import 'info.dart';

class HomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  static const Color kGold = Color(0xFFD4AF37);

  final List<String> facts = [
    'Nigeria is rich in over 40 different mineral resources.',
    'Gold deposits are found in several states, including Osun and Zamfara.',
    'Limestone is a key raw material in cement production.',
    'Tin mining played a big role in Nigeria’s economy in the 20th century.',
    'Coal once powered much of Nigeria’s early industrial growth.',
  ];

  int _currentFactIndex = 0;
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    Future.delayed(const Duration(seconds: 4), _rotateFact);
  }

  void _rotateFact() {
    if (!mounted) return;
    setState(() => _currentFactIndex = (_currentFactIndex + 1) % facts.length);
    Future.delayed(const Duration(seconds: 4), _rotateFact);
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  Widget _shimmerTitle(String text) {
    return AnimatedBuilder(
      animation: _shimmerController,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            final double move = (_shimmerController.value * 2) - 1;
            return LinearGradient(
              begin: Alignment(-1.0 + move, -0.3),
              end: Alignment(1.0 + move, 0.3),
              colors: [
                kGold.withOpacity(0.5),
                Colors.white.withOpacity(0.95),
                kGold.withOpacity(0.85),
              ],
              stops: const [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final double topHeight = height * 0.52;
    final bool dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: PopupMenuButton<String>(
          icon: Icon(Icons.menu, color: kGold),
          onSelected: (value) {
            if (value == 'Admin Panel') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminLoginPage()),
              );
            } else if (value == 'About Us' ||
                value == 'Contact Us' ||
                value == 'Quiz') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => InfoPage(section: value), // 👈 pass section name
                ),
              );
            }
          },
          itemBuilder:
              (context) => const [
                PopupMenuItem(value: 'About Us', child: Text('About Us')),
                PopupMenuItem(value: 'Contact Us', child: Text('Contact Us')),
                PopupMenuItem(value: 'Quiz', child: Text('Quiz')),
                PopupMenuItem(value: 'Admin Panel', child: Text('Admin Panel')),
                PopupMenuItem(value: 'Settings', child: Text('Settings')),
              ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: kGold,
            ),
            onPressed: widget.onThemeToggle,
            tooltip: 'Toggle theme',
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart, color: kGold),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StorePage()),
              );
            },
            tooltip: 'Store',
          ),
        ],
      ),
      body: Column(
        children: [
          // 👇 Rest of your code is untouched
          Container(
            height: topHeight,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [kGold, Colors.black, Color(0xFF222222)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.55, 1.0],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _shimmerTitle('GeoTrade'),
                      const SizedBox(height: 10),
                      Text(
                        'Nigerian Mineral Resources',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey.shade100,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 28),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ExplorePage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.explore),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 6.0),
                          child: Text(
                            'Explore',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kGold,
                          foregroundColor: Colors.black,
                          elevation: 10,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 36,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          shadowColor: kGold.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),

          const SizedBox(height: 18),
          Expanded(child: Container()),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                Text(
                  'Did You Know?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kGold,
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 700),
                  transitionBuilder: (child, animation) {
                    final offset = Tween<Offset>(
                      begin: const Offset(0, 0.15),
                      end: Offset.zero,
                    ).animate(animation);
                    return SlideTransition(
                      position: offset,
                      child: FadeTransition(opacity: animation, child: child),
                    );
                  },
                  child: Text(
                    facts[_currentFactIndex],
                    key: ValueKey<int>(_currentFactIndex),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.5,
                      color: dark ? Colors.white70 : Colors.black87,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}
