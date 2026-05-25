import 'package:flutter/material.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukPembeliDetail extends StatefulWidget {
  final Produk produk;

  const ProdukPembeliDetail({super.key, required this.produk});

  @override
  State<ProdukPembeliDetail> createState() => _ProdukPembeliDetailState();
}

class _ProdukPembeliDetailState extends State<ProdukPembeliDetail> {
  bool _isBuying = false;

  Future<void> _beliProduk() async {
    setState(() {
      _isBuying = true;
    });

    try {
      await ProdukBloc.beliProduk(id: widget.produk.id!);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Produk berhasil dibeli')));
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (BuildContext context) =>
            WarningDialog(description: _pesanError(error)),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isBuying = false;
        });
      }
    }
  }

  String _pesanError(Object error) {
    final message = error.toString();
    if (message.contains('Stok produk habis')) {
      return 'Stok produk habis';
    }
    if (message.contains('hanya bisa dilakukan pembeli')) {
      return 'Pembelian hanya bisa dilakukan akun pembeli';
    }
    return 'Pembelian gagal, silahkan coba lagi';
  }

  @override
  Widget build(BuildContext context) {
    final persediaan = widget.produk.persediaan ?? 0;
    final bisaDibeli = persediaan > 0 && !_isBuying;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.produk.gambar != null && widget.produk.gambar!.isNotEmpty
                    ? Image.network(
                        widget.produk.gambar!,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.image_not_supported, size: 100),
                const SizedBox(height: 16),
                Text(
                  widget.produk.namaProduk ?? "Tanpa Nama",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "Kode : ${widget.produk.kodeProduk}",
                  style: const TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Harga : Rp. ${widget.produk.harga.toString()}",
                  style: const TextStyle(fontSize: 18.0),
                ),
                Text(
                  "Persediaan : $persediaan",
                  style: TextStyle(
                    fontSize: 18.0,
                    color: persediaan > 0 ? Colors.black87 : Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: bisaDibeli ? _beliProduk : null,
                  child: Text(
                    _isBuying
                        ? "MEMBELI..."
                        : persediaan > 0
                        ? "BELI"
                        : "STOK HABIS",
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
