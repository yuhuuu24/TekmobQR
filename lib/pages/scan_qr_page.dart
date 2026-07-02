import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanQrPage extends StatefulWidget {
  const ScanQrPage({super.key});

  @override
  State<ScanQrPage> createState() => _ScanQrPageState();
}

class _ScanQrPageState extends State<ScanQrPage> {
  final MobileScannerController controller = MobileScannerController();

  String hasilScan = "Belum ada hasil scan.";
  bool sudahScan = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void scanLagi() {
    setState(() {
      sudahScan = false;
      hasilScan = "Belum ada hasil scan.";
    });

    controller.start();
  }

  void copyHasil() {
    if (hasilScan == "Belum ada hasil scan.") return;

    Clipboard.setData(
      ClipboardData(text: hasilScan),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Hasil berhasil disalin."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR Code"),
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff8D6E63),
                Color(0xffFFF8E7),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 10),

                const Icon(
                  Icons.qr_code_scanner,
                  size: 80,
                  color: Colors.white,
                ),

                const SizedBox(height: 10),

                const Text(
                  "Arahkan kamera ke QR Code",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        flex: 5,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: MobileScanner(
                            controller: controller,
                            onDetect: (capture) {
                              if (sudahScan) return;

                              final List<Barcode> barcodes =
                                  capture.barcodes;

                              if (barcodes.isNotEmpty) {
                                final value =
                                    barcodes.first.rawValue;

                                if (value != null) {
                                  setState(() {
                                    hasilScan = value;
                                    sudahScan = true;
                                  });

                                  controller.stop();
                                }
                              }
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding:
                              const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              const Text(
                                "Hasil Scan",
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 10),

                              SelectableText(
                                hasilScan,
                                textAlign:
                                    TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: copyHasil,
                          icon: const Icon(Icons.copy),
                          label:
                              const Text("Copy Hasil"),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: scanLagi,
                          icon: const Icon(
                              Icons.restart_alt),
                          label:
                              const Text("Scan Lagi"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}