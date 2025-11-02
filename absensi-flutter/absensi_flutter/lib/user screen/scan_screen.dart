import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import '../services/api_service.dart';

class ScanScreen extends StatefulWidget {
  final String token;
  const ScanScreen({super.key, required this.token});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  String result = "Belum ada hasil scan";
  bool loading = false;

  Future<void> _scan() async {
    try {
      final scanRes = await FlutterBarcodeScanner.scanBarcode(
        "#ff6666",
        "Batal",
        true,
        ScanMode.QR,
      );

      if (scanRes == "-1") return;

      setState(() {
        result = scanRes;
        loading = true;
      });

      final response = await ApiService.absenScan(widget.token, scanRes);

      setState(() => loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response['message'] ?? 'Scan gagal')),
      );
    } catch (e) {
      setState(() {
        result = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR")),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(result, textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _scan,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text("Mulai Scan"),
                  ),
                ],
              ),
      ),
    );
  }
}
