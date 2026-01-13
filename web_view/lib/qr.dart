import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class HospitalQrView extends StatelessWidget {
  const HospitalQrView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: QrImageView(
          data: 'https://www.batitipmerkezi.com',
          version: QrVersions.auto,
          size: 250.0, // Kodun büyüklüğü
          backgroundColor: Colors.white,
          errorCorrectionLevel: QrErrorCorrectLevel.H,
        ),
      ),
    );
  }
}
