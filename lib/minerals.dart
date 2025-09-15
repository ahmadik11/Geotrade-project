import 'package:flutter/material.dart';
import 'mineral_detail.dart';

class MineralsPage extends StatefulWidget {
  final String category;
  const MineralsPage({super.key, required this.category});

  @override
  State<MineralsPage> createState() => _MineralsPageState();
}

class _MineralsPageState extends State<MineralsPage> {
  late final List<Map<String, String>> minerals;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    minerals = _getMinerals(widget.category);
  }

  void scrollRight() {
    _scrollController.animateTo(
      _scrollController.offset + 300,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void scrollLeft() {
    _scrollController.animateTo(
      _scrollController.offset - 300,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  List<Map<String, String>> _getMinerals(String category) {
    if (category == 'Metallic') {
      return [
        {
          'name': 'Gold',
          'description': 'A precious metal found in multiple Nigerian states.',
        },
        {
          'name': 'Tin',
          'description': 'An important metallic resource used in alloys.',
        },
        {
          'name': 'Iron Ore',
          'description': 'Used for steel production and industrial use.',
        },
        {
          'name': 'Lead',
          'description': 'Extensively mined in Nigeria, used in batteries.',
        },
        {
          'name': 'Zinc',
          'description': 'Occurs alongside lead, used for galvanization.',
        },
        {
          'name': 'Copper',
          'description': 'Valuable for electrical wiring and electronics.',
        },
        {
          'name': 'Chromite',
          'description': 'Used in making stainless steel and alloys.',
        },
      ];
    } else {
      return [
        {
          'name': 'Limestone',
          'description': 'Used in cement production and agriculture.',
        },
        {
          'name': 'Gypsum',
          'description': 'Essential for plaster and fertilizer.',
        },
        {
          'name': 'Barite',
          'description': 'Used in drilling mud for oil exploration.',
        },
        {
          'name': 'Kaolin',
          'description': 'A type of clay used in ceramics and paper.',
        },
        {
          'name': 'Feldspar',
          'description': 'Commonly used in glass and ceramics.',
        },
        {
          'name': 'Phosphate',
          'description': 'Important for fertilizer production.',
        },
        {
          'name': 'Salt',
          'description': 'Extensively mined, essential for food and industry.',
        },
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMetallic = widget.category == 'Metallic';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.category} Minerals',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFD700),
            fontSize: 28,
          ),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFFFFD700)),
        elevation: 0,
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: scrollLeft,
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: 260,
                  child: ListView.builder(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: minerals.length,
                    itemBuilder: (context, index) {
                      final mineral = minerals[index];
                      return _HoverMineralCard(
                        mineral: mineral,
                        isMetallic: isMetallic,
                      );
                    },
                  ),
                ),
              ),
              IconButton(
                onPressed: scrollRight,
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HoverMineralCard extends StatefulWidget {
  final Map<String, String> mineral;
  final bool isMetallic;
  const _HoverMineralCard({required this.mineral, required this.isMetallic});

  @override
  State<_HoverMineralCard> createState() => _HoverMineralCardState();
}

class _HoverMineralCardState extends State<_HoverMineralCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final Gradient bgGradient =
        widget.isMetallic
            ? const LinearGradient(
              colors: [Color(0xFFFFD700), Colors.grey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
            : const LinearGradient(
              colors: [Colors.lightBlueAccent, Colors.grey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: _isHovering ? 200 : 180,
        height: _isHovering ? 280 : 260,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: bgGradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: _isHovering ? 12 : 8,
              offset: const Offset(2, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.white.withOpacity(0.3),
              child: const Icon(Icons.landscape, color: Colors.white, size: 30),
            ),
            Text(
              widget.mineral['name']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              widget.mineral['description']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (_) => MineralDetailPage(
                          mineralName: widget.mineral['name']!,
                        ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Details', style: TextStyle(fontSize: 14)),
            ),
          ],
        ),
      ),
    );
  }
}
