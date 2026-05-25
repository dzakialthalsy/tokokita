class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  int? harga;
  String? gambar;
  int? persediaan;

  Produk({
    this.id,
    this.kodeProduk,
    this.namaProduk,
    this.harga,
    this.gambar,
    this.persediaan,
  });

  factory Produk.fromJson(Map<String, dynamic> obj) {
    return Produk(
      id: _toInt(obj['id']),
      kodeProduk: obj['kode_produk']?.toString(),
      namaProduk: obj['nama_produk']?.toString(),
      harga: _toInt(obj['harga']),
      gambar: obj['gambar']?.toString(),
      persediaan: _toInt(obj['persediaan']) ?? 0,
    );
  }

  static int? _toInt(dynamic value) {
    if (value is int) {
      return value;
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }
}
