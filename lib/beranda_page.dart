import 'package:flutter/material.dart';
import 'food_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            _HeaderSearch(),
            _MainMenuGrid(),
            _PromoBanner(),
            _NewInTownSection(),
          ],
        ),
      ),
      bottomNavigationBar: _CustomBottomNavBar(),
    );
  }
}

//// ================= HEADER =================
class _HeaderSearch extends StatelessWidget {
  const _HeaderSearch();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      color: Colors.green,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      icon: Icon(Icons.search),
                      hintText: 'Cari makanan atau layanan',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.notifications, color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//// ================= MENU GRID =================
class _MainMenuGrid extends StatelessWidget {
  const _MainMenuGrid();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          _MenuItem(icon: Icons.fastfood, label: 'Food'),
          _MenuItem(icon: Icons.motorcycle, label: 'Bike'),
          _MenuItem(icon: Icons.directions_car, label: 'Car'),
          _MenuItem(icon: Icons.local_shipping, label: 'Express'),
          _MenuItem(icon: Icons.shopping_bag, label: 'Mart'),
          _MenuItem(icon: Icons.receipt, label: 'Bills'),
          _MenuItem(icon: Icons.restaurant, label: 'Dine Out'),
          _MenuItem(icon: Icons.grid_view, label: 'More'),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (label == 'Food') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FoodPage()),
          );
        }
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.green.shade100,
            child: Icon(icon, color: Colors.green),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

//// ================= PROMO BANNER =================
class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'Diskon makanan hingga 50%\nPesan sekarang!',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Icon(Icons.fastfood, size: 80, color: Colors.green.shade300),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}

//// ================= NEW IN TOWN =================
class _NewInTownSection extends StatelessWidget {
  const _NewInTownSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Baru di sini?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _PromoCard(),
        ],
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: Text(
          'Gratis Ongkir untuk pengguna baru!',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

//// ================= BOTTOM NAV =================
class _CustomBottomNavBar extends StatelessWidget {
  const _CustomBottomNavBar();

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Colors.green,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Activity'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
    );
  }
}
