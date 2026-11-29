
import 'package:flutter/material.dart';

import 'cat_profile_screen.dart';
import 'create_cat_screen.dart';
import 'qr_scanner_screen.dart';
import '../models/cat_profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CatProfile> _cats = [];

  static const Color pink = Color(0xFFD96B9B);
  static const Color darkPink = Color(0xFFAD527B);

  Future<void> _addCat() async {
    final result = await Navigator.push<CatProfile>(
      context,
      MaterialPageRoute(
        builder: (_) => const CreateCatScreen(),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        _cats.add(result);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Cat profile added to this session!',
          ),
        ),
      );
    }
  }

  Future<void> _scanQr() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => const QrScannerScreen(),
      ),
    );

    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Scanned profile link: $result'),
        ),
      );
    }
  }

  void _openCat(CatProfile cat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CatProfileScreen(cat: cat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8FB),
        elevation: 0,
        title: const Text(
          'PawID',
          style: TextStyle(
            color: darkPink,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _scanQr,
            icon: const Icon(
              Icons.qr_code_scanner_rounded,
              color: pink,
              size: 27,
            ),
            tooltip: 'Scan QR',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFFFE4EF),
                      Color(0xFFFFF1F6),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.pets_rounded,
                      size: 42,
                      color: pink,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Every Cat Deserves an Identity',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: darkPink,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Create a beautiful personal ID for your beloved cat.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF987787),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkPink,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _actionCard(
                      icon: Icons.add_circle_outline,
                      title: 'Create Cat ID',
                      onTap: _addCat,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _actionCard(
                      icon: Icons.qr_code_scanner,
                      title: 'Scan QR',
                      onTap: _scanQr,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'My Cats',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkPink,
                ),
              ),

              const SizedBox(height: 14),

              if (_cats.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(26),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: const Color(0xFFF5D5E2),
                    ),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.pets_outlined,
                        size: 48,
                        color: pink,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'No cat profiles yet',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: darkPink,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Create your first Cat ID to see it here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF987787),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ..._cats.map(
                  (cat) => Card(
                    color: Colors.white,
                    elevation: 1,
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFFFE4EF),
                        child: Icon(
                          Icons.pets,
                          color: pink,
                        ),
                      ),
                      title: Text(
                        cat.catName,
                        style: const TextStyle(
                          color: darkPink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text('PawID: ${cat.catId}'),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: pink,
                      ),
                      onTap: () => _openCat(cat),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addCat,
        backgroundColor: pink,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 24,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFF5D5E2),
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 34, color: pink),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: darkPink,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
