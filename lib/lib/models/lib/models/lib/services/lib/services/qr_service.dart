
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrService {
  QrService._();

  /// Creates a QR code for a cat's public profile URL.
  static Widget buildCatQrCode({
    required String profileUrl,
    double size = 200,
  }) {
    if (profileUrl.trim().isEmpty ||
        !Uri.tryParse(profileUrl)!.hasScheme) {
      throw ArgumentError('A valid profile URL is required.');
    }

    return QrImageView(
      data: profileUrl,
      version: QrVersions.auto,
      size: size,
      backgroundColor: Colors.white,
      errorCorrectionLevel: QrErrorCorrectLevel.H,
    );
  }
}
