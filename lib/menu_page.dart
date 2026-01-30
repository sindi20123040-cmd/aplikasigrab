import 'package:flutter/material.dart';
import 'checkout_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int ayam = 0;
  int nasi = 0;
  int minum = 0;

  int get total => (ayam * 15000) + (nasi * 5000) + (minum * 7000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Ayam Geprek Juara')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _MenuItem(
                  name: 'Ayam Geprek',
                  price: 15000,
                  count: ayam,
                  onAdd: () => setState(() => ayam++),
                  onRemove: () {
                    if (ayam > 0) setState(() => ayam--);
                  },
                ),
                _MenuItem(
                  name: 'Nasi Putih',
                  price: 5000,
                  count: nasi,
                  onAdd: () => setState(() => nasi++),
                  onRemove: () {
                    if (nasi > 0) setState(() => nasi--);
                  },
                ),
                _MenuItem(
                  name: 'Es Teh',
                  price: 7000,
                  count: minum,
                  onAdd: () => setState(() => minum++),
                  onRemove: () {
                    if (minum > 0) setState(() => minum--);
                  },
                ),
              ],
            ),
          ),

          /// BOTTOM CHECKOUT BAR
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: Rp $total',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                ElevatedButton(
                  onPressed: total == 0
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CheckoutPage(
                                ayam: ayam,
                                nasi: nasi,
                                minum: minum,
                                total: total,
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text('Pesan'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String name;
  final int price;
  final int count;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _MenuItem({
    required this.name,
    required this.price,
    required this.count,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.fastfood),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Rp $price'),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(count.toString()),
              IconButton(
                onPressed: onAdd,
                icon: const Icon(Icons.add_circle, color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
