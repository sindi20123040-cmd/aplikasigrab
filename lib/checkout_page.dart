import 'package:flutter/material.dart';

class CheckoutPage extends StatelessWidget {
  final int ayam;
  final int nasi;
  final int minum;
  final int total;

  const CheckoutPage({
    super.key,
    required this.ayam,
    required this.nasi,
    required this.minum,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text('Checkout')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _AddressSection(),
                const SizedBox(height: 16),
                _OrderDetail(ayam: ayam, nasi: nasi, minum: minum),
                const SizedBox(height: 16),
                _PaymentDetail(total: total),
              ],
            ),
          ),

          /// BOTTOM BUTTON
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pesanan berhasil dibuat 🎉')),
                );
              },
              child: const Text(
                'Pesan & antar sekarang',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Alamat pengantaran',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text('Rumah • Sindi'),
          Text('Jl. Babakanhalteu, Baleendah'),
        ],
      ),
    );
  }
}

class _OrderDetail extends StatelessWidget {
  final int ayam;
  final int nasi;
  final int minum;

  const _OrderDetail({
    required this.ayam,
    required this.nasi,
    required this.minum,
  });

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pesanan', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          if (ayam > 0) _row('Ayam Geprek', ayam, 15000),
          if (nasi > 0) _row('Nasi Putih', nasi, 5000),
          if (minum > 0) _row('Es Teh', minum, 7000),

          const SizedBox(height: 8),
          TextButton(onPressed: () {}, child: const Text('+ Tambah catatan')),
        ],
      ),
    );
  }

  Widget _row(String name, int qty, int price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text('$qty x $name'), Text('Rp ${qty * price}')],
      ),
    );
  }
}

class _PaymentDetail extends StatelessWidget {
  final int total;

  const _PaymentDetail({required this.total});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rincian pembayaran',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _row('Harga', total),
          _row('Biaya layanan', 2000),
          _row('Biaya pengantaran', 8000),

          const Divider(),
          _row('Total pembayaran', total + 10000, bold: true),
        ],
      ),
    );
  }

  Widget _row(String label, int value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          'Rp $value',
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}
