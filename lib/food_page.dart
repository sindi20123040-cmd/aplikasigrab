import 'package:flutter/material.dart';
import 'menu_page.dart';

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: _SearchBar(),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            /// PROMO SECTION
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _PromoCard(
                    title: 'Diskon 20%',
                    subtitle: 'Tinggi Protein',
                    color: Colors.red,
                  ),
                  _PromoCard(
                    title: 'Diskon 20%',
                    subtitle: 'Rendah Kalori',
                    color: Colors.green,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Resto dengan rating jempolan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            /// RESTO LIST
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: const [
                  _RestoCard(
                    name: 'Ayam Geprek Juara',
                    category: 'Ayam • Nasi',
                    rating: '4.8',
                    distance: '1.2 km',
                    price: '20.000',
                  ),
                  _RestoCard(
                    name: 'Bakso Mantap',
                    category: 'Bakso • Mie',
                    rating: '4.7',
                    distance: '900 m',
                    price: '18.000',
                  ),
                  _RestoCard(
                    name: 'Mie Pedas Level',
                    category: 'Mie • Pedas',
                    rating: '4.9',
                    distance: '1.5 km',
                    price: '22.000',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: const [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8),
          Text('Lagi mau makan apa?', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;

  const _PromoCard({
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(subtitle),
        ],
      ),
    );
  }
}

class _RestoCard extends StatelessWidget {
  final String name;
  final String category;
  final String rating;
  final String distance;
  final String price;

  const _RestoCard({
    required this.name,
    required this.category,
    required this.rating,
    required this.distance,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MenuPage()),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
              ),
              child: const Icon(Icons.fastfood, size: 40),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(category, style: const TextStyle(color: Colors.grey)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const SizedBox(width: 4),
                        Text(rating),
                        const SizedBox(width: 8),
                        Text('• $distance'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('Mulai $price'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
