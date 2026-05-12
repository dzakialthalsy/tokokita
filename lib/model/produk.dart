class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  int? harga;

  Produk({this.id, this.kodeProduk, this.namaProduk, this.harga});

  factory Produk.fromJson(Map<String, dynamic> obj) {
    return Produk(
      id: obj['id'],
      kodeProduk: obj['kode_produk'], // Harus sesuai key dari API
      namaProduk: obj['nama_produk'], // Harus sesuai key dari API
      harga: obj['harga'],
    );
  }
}
