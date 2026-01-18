import 'package:flutter/material.dart';
import '../models/motor.dart';
import '../services/api_service.dart';

class EditMotorPage extends StatefulWidget {
  final Motor motor;

  const EditMotorPage({super.key, required this.motor});

  @override
  State<EditMotorPage> createState() => _EditMotorPageState();
}

class _EditMotorPageState extends State<EditMotorPage> {
  late TextEditingController namaCtrl;
  late TextEditingController stokCtrl;
  late TextEditingController hargaCtrl;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Mengisi controller dengan data yang sudah ada
    namaCtrl = TextEditingController(text: widget.motor.nama);
    stokCtrl = TextEditingController(text: widget.motor.stok.toString());
    hargaCtrl = TextEditingController(text: widget.motor.harga.toString());
  }

  @override
  void dispose() {
    namaCtrl.dispose();
    stokCtrl.dispose();
    hargaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Edit Data Motor'),
        elevation: 0,
        backgroundColor: Colors.orangeAccent, // Warna orange untuk membedakan dengan Tambah (Biru)
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.edit_note, color: Colors.orangeAccent, size: 30),
                const SizedBox(width: 10),
                Text(
                  'Ubah Informasi: ${widget.motor.idmotor}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Input Nama Motor
                    TextField(
                      controller: namaCtrl,
                      decoration: InputDecoration(
                        labelText: 'Nama Motor',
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

                    // Tombol Update
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: _isLoading ? null : () async {
                          if (namaCtrl.text.isEmpty || stokCtrl.text.isEmpty || hargaCtrl.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Data tidak boleh ada yang kosong')),
                            );
                            return;
                          }

                          setState(() => _isLoading = true);

                          try {
                            await ApiService.updateMotor(
                              widget.motor.idmotor,
                              namaCtrl.text,
                              int.parse(stokCtrl.text),
                              int.parse(hargaCtrl.text),
                            );

                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Data berhasil diperbarui'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              Navigator.pop(context, true); // Kembali dan refresh list
                            }
                          } catch (e) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Gagal update: $e'),
                                  backgroundColor: Colors.redAccent,
                                ),
                              );
                            }
                          } finally {
                            if (mounted) setState(() => _isLoading = false);
                          }
                        },
                        icon: _isLoading
                            ? const SizedBox.shrink()
                            : const Icon(Icons.system_update_alt, color: Colors.white),
                        label: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                            'PERBARUI DATA',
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