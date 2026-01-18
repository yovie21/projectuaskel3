import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddMotorPage extends StatefulWidget {
  @override
  State<AddMotorPage> createState() => _AddMotorPageState();
}

class _AddMotorPageState extends State<AddMotorPage> {
  final idCtrl = TextEditingController();
  final namaCtrl = TextEditingController();
  final stokCtrl = TextEditingController();
  final hargaCtrl = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Tambah Motor Baru'),
        elevation: 0,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informasi Kendaraan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Input ID Motor
                    TextField(
                      controller: idCtrl,
                      decoration: InputDecoration(
                        labelText: 'ID Motor',
                        hintText: 'Contoh: MTR-001',
                        prefixIcon: const Icon(Icons.qr_code_scanner),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Input Nama Motor
                    TextField(
                      controller: namaCtrl,
                      decoration: InputDecoration(
                        labelText: 'Nama Motor',
                        hintText: 'Contoh: Honda Vario 160',
                        prefixIcon: const Icon(Icons.motorcycle),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        // Input Stok
                        Expanded(
                          child: TextField(
                            controller: stokCtrl,
                            decoration: InputDecoration(
                              labelText: 'Stok',
                              prefixIcon: const Icon(Icons.inventory_2_outlined),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Input Harga
                        Expanded(
                          flex: 2,
                          child: TextField(
                            controller: hargaCtrl,
                            decoration: InputDecoration(
                              labelText: 'Harga',
                              prefixIcon: const Icon(Icons.payments_outlined),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Tombol Simpan
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _isLoading ? null : () async {
                          if (idCtrl.text.isEmpty ||
                              namaCtrl.text.isEmpty ||
                              stokCtrl.text.isEmpty ||
                              hargaCtrl.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Semua field wajib diisi')),
                            );
                            return;
                          }

                          setState(() => _isLoading = true);

                          try {
                            await ApiService.addMotor(
                              idCtrl.text,
                              namaCtrl.text,
                              int.parse(stokCtrl.text),
                              int.parse(hargaCtrl.text),
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Motor berhasil ditambahkan'),
                                backgroundColor: Colors.green,
                              ),
                            );

                            Navigator.pop(context, true);
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Gagal simpan: $e'),
                                backgroundColor: Colors.redAccent,
                              ),
                            );
                          } finally {
                            if (mounted) setState(() => _isLoading = false);
                          }
                        },
                        icon: _isLoading
                            ? const SizedBox.shrink()
                            : const Icon(Icons.save, color: Colors.white),
                        label: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                            'SIMPAN DATA',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}