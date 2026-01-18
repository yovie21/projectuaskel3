import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/motor.dart';

class ApiService {
  /// Mengambil IP dari argumen --dart-define saat run.
  /// Jika tidak diisi, default ke '10.0.2.2' (localhost untuk Android Emulator).
  static const String _serverIp = String.fromEnvironment(
      'SERVER_IP',
      defaultValue: '10.0.2.2'
  );

  /// Base URL dinamis berdasarkan IP yang dilempar saat run
  static const String baseUrl = "http://$_serverIp:8000/api";

  // REGISTER
  static Future<bool> register(String nama, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Accept': 'application/json'},
      body: {
        'nama': nama,
        'email': email,
        'password': password,
      },
    );
    print('REGISTER STATUS: ${response.statusCode} (IP: $_serverIp)');
    return response.statusCode == 200;
  }

  // LOGIN
  static Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );
    return response.statusCode == 200;
  }

  // GET MOTOR
  static Future<List<Motor>> getMotors() async {
    final response = await http.get(Uri.parse('$baseUrl/motor'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((e) => Motor.fromJson(e)).toList();
    } else {
      throw Exception('Gagal ambil data motor');
    }
  }

  // TAMBAH MOTOR
  static Future<void> addMotor(
      String idmotor, String nama, int stok, int harga) async {
    final response = await http.post(
      Uri.parse('$baseUrl/motor'),
      headers: {'Accept': 'application/json'},
      body: {
        'idmotor': idmotor,
        'nama': nama,
        'stok': stok.toString(),
        'harga': harga.toString(),
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) return;

    print('Gagal Add Motor (Status: ${response.statusCode})');
    try {
      final body = jsonDecode(response.body);
      String pesanError = body['message'] ?? body['error'] ?? 'Terjadi kesalahan';
      throw Exception(pesanError);
    } catch (e) {
      if (e is FormatException) throw Exception('Server Error: ${response.statusCode}');
      rethrow;
    }
  }

  // UPDATE MOTOR
  static Future<void> updateMotor(
      String idmotor, String nama, int stok, int harga) async {
    final response = await http.put(
      Uri.parse('$baseUrl/motor/$idmotor'),
      headers: {'Accept': 'application/json'},
      body: {
        'nama': nama,
        'stok': stok.toString(),
        'harga': harga.toString(),
      },
    );

    if (response.statusCode != 200) throw Exception('Gagal update motor');
  }

  // HAPUS MOTOR
  static Future<void> deleteMotor(String idmotor) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/motor/$idmotor'),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode != 200) throw Exception('Gagal hapus motor');
  }
}