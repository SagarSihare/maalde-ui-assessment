import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _openedCardIndex = -1;
  final int crossAxisCount = 3;

  final List<String> cards = [
    "Natural\nDiamonds",
    "Lab-grown\nDiamonds",
    "Gemstone",
    "Jewellery",
    "Do it\nYourself",
    "Education",
    "About Us",
  ];

  final List<String> dropdownItems = [
    "Collection",
    "Best Selling",
    "Seasonal Offer",
    "Occasion Offer",
    "Deals",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: _buildGridWithDropdown(),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildGridWithDropdown() {
    List<Widget> widgets = [];
    int totalRows = (cards.length / crossAxisCount).ceil();

    for (int row = 0; row < totalRows; row++) {
      int start = row * crossAxisCount;

      widgets.add(
        Row(
          children: List.generate(crossAxisCount, (i) {
            int index = start + i;

            if (index < cards.length) {
              bool isOpen = _openedCardIndex == index;

              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: GridCard(
                    title: cards[index],
                    isOpen: isOpen,
                    onTap: () {
                      setState(() {
                        _openedCardIndex = isOpen ? -1 : index;
                      });
                    },
                  ),
                ),
              );
            }

            return const Expanded(child: SizedBox());
          }),
        ),
      );

      if (_openedCardIndex != -1 &&
          (_openedCardIndex ~/ crossAxisCount) == row) {
        widgets.add(const SizedBox(height: 8));
        widgets.add(DropdownList(items: dropdownItems));
        widgets.add(const SizedBox(height: 12));
      }
    }

    return widgets;
  }
}

class GridCard extends StatelessWidget {
  final String title;
  final bool isOpen;
  final VoidCallback onTap;

  const GridCard({
    super.key,
    required this.title,
    required this.isOpen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                const Icon(Icons.diamond, size: 28),
              ],
            ),
          ),
          Positioned(
            top: 6,
            right: 6,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: AnimatedRotation(
                turns: isOpen ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: const Icon(Icons.keyboard_arrow_down),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DropdownList extends StatelessWidget {
  final List<String> items;

  const DropdownList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0FF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: items.map((item) {
          return Column(
            children: [
              ListTile(
                title: Text(
                  item,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                trailing: const Icon(Icons.keyboard_arrow_down, size: 20),
                onTap: () {},
              ),
              if (item != items.last)
                const Divider(height: 1),
            ],
          );
        }).toList(),
      ),
    );
  }
}