import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'otp_page.dart';

class GrabLoginPage extends StatefulWidget {
  const GrabLoginPage({super.key});

  @override
  State<GrabLoginPage> createState() => _GrabLoginPageState();
}

class _GrabLoginPageState extends State<GrabLoginPage> {
  final TextEditingController phoneController = TextEditingController();

  void _goToOtp() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpPage(phoneNumber: phoneController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00B14F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              /// LOGO
              const Text(
                'Grab',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                'Selamat datang!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Masukkan nomor ponselmu.',
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 30),

              /// INPUT NO HP
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: '8765 4321',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// TOMBOL LANJUT (OTP)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _goToOtp,
                  child: const Text(
                    'Lanjut',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// ATAU
              Row(
                children: [
                  Expanded(
                    child: Divider(color: Colors.white.withOpacity(0.5)),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('atau', style: TextStyle(color: Colors.white)),
                  ),
                  Expanded(
                    child: Divider(color: Colors.white.withOpacity(0.5)),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// LOGIN FACEBOOK
              _socialButton(
                icon: FontAwesomeIcons.facebook,
                text: 'Lanjutkan dengan Facebook',
                iconColor: Colors.blue,
              ),

              /// LOGIN GOOGLE
              _socialButton(
                icon: FontAwesomeIcons.google,
                text: 'Lanjutkan dengan Google',
                iconColor: Colors.red,
              ),

              /// LOGIN APPLE
              _socialButton(
                icon: FontAwesomeIcons.apple,
                text: 'Lanjutkan dengan Apple',
                iconColor: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// WIDGET TOMBOL SOSIAL
  Widget _socialButton({
    required IconData icon,
    required String text,
    required Color iconColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          Icon(icon, color: iconColor),
          const SizedBox(width: 20),
          Text(
            text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
