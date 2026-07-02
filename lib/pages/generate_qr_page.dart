import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class GenerateQrPage extends StatefulWidget {
  const GenerateQrPage({super.key});

  @override
  State<GenerateQrPage> createState() => _GenerateQrPageState();
}

class _GenerateQrPageState extends State<GenerateQrPage> {
  final TextEditingController controller = TextEditingController();

  String qrData = "";

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void generateQr() {
    if (controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Masukkan teks terlebih dahulu."),
        ),
      );
      return;
    }

    setState(() {
      qrData = controller.text.trim();
    });
  }

  void clearQr() {
    controller.clear();

    setState(() {
      qrData = "";
    });
  }

  void copyText() {
    if (qrData.isEmpty) return;

    Clipboard.setData(
      ClipboardData(text: qrData),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Teks berhasil disalin."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generate QR Code"),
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Icon(
                  Icons.qr_code_2,
                  color: Colors.white,
                  size: 90,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Generate QR Code",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: "Masukkan teks...",
                    prefixIcon: const Icon(Icons.edit),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: generateQr,
                    icon: const Icon(Icons.qr_code),
                    label: const Text("Generate QR"),
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: clearQr,
                    icon: const Icon(Icons.delete),
                    label: const Text("Clear"),
                  ),
                ),

                if (qrData.isNotEmpty) ...[
                  const SizedBox(height: 35),

                  Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          QrImageView(
                            data: qrData,
                            version: QrVersions.auto,
                            size: 220,
                          ),

                          const SizedBox(height: 15),

                          SelectableText(
                            qrData,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 15),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: copyText,
                              icon: const Icon(Icons.copy),
                              label: const Text("Copy Text"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}