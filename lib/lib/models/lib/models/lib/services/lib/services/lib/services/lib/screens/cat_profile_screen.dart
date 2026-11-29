
import 'package:flutter/material.dart';

import '../models/cat_profile.dart';
import '../services/qr_service.dart';

class CatProfileScreen extends StatelessWidget {
  final CatProfile cat;

  const CatProfileScreen({
    super.key,
    required this.cat,
  });

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFD96B9B);
    const darkPink = Color(0xFFAD527B);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),
      appBar: AppBar(
        title: const Text(
          'Cat Profile',
          style: TextStyle(
            color: darkPink,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFFFF8FB),
        elevation: 0,
        iconTheme: const IconThemeData(color: darkPink),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: const Color(0xFFF5D5E2),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: pink.withOpacity(0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: cat.photoUrl.isNotEmpty
                          ? Image.network(
                              cat.photoUrl,
                              width: 150,
                              height: 150,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) {
                                return _photoPlaceholder();
                              },
                            )
                          : _photoPlaceholder(),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      cat.catName,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: darkPink,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      'PawID: ${cat.catId}',
                      style: const TextStyle(
                        color: pink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 24),

                    _infoRow(
                      'Date of Birth',
                      '${cat.dateOfBirth.day}/'
                          '${cat.dateOfBirth.month}/'
                          '${cat.dateOfBirth.year}',
                    ),

                    _infoRow('Gender', cat.gender),
                    _infoRow('Owner', cat.ownerName),
                    _infoRow('Username', '@${cat.username}'),

                    const SizedBox(height: 24),

                    const Text(
                      'Scan Cat Profile QR',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: darkPink,
                      ),
                    ),

                    const SizedBox(height: 12),

                    if (cat.profileUrl.isNotEmpty)
                      QrService.buildCatQrCode(
                        profileUrl: cat.profileUrl,
                        size: 180,
                      )
                    else
                      const Text(
                        'Profile link is not available yet.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),

                    const SizedBox(height: 12),

                    if (cat.profileUrl.isNotEmpty)
                      SelectableText(
                        cat.profileUrl,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: pink,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'A special identity for your beloved cat.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF987787),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photoPlaceholder() {
    return Container(
      width: 150,
      height: 150,
      color: const Color(0xFFFFEAF2),
      alignment: Alignment.center,
      child: const Icon(
        Icons.pets_rounded,
        size: 65,
        color: Color(0xFFD96B9B),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF987787),
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Color(0xFFAD527B),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
