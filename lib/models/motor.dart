class Motor {
  final String idmotor;
  final String nama;
  final int stok;
  final int harga;

  Motor({
    required this.idmotor,
    required this.nama,
    required this.stok,
    required this.harga,
  });

  factory Motor.fromJson(Map<String, dynamic> json) {
    return Motor(
      idmotor: json['idmotor'].toString(),
      nama: json['nama'].toString(),
      stok: int.parse(json['stok'].toString()),
      harga: int.parse(
        double.parse(json['harga'].toString()).toStringAsFixed(0),
      ),
    );
  }
}
