import 'package:flutter/material.dart';
import 'package:tokokita/bloc/logout_bloc.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_pembeli_detail.dart';
import 'package:tokokita/ui/profil_page.dart';

class ProdukPembeliPage extends StatefulWidget {
  const ProdukPembeliPage({super.key});

  @override
  State<ProdukPembeliPage> createState() => _ProdukPembeliPageState();
}

class _ProdukPembeliPageState extends State<ProdukPembeliPage> {
  late Future<List<Produk>> _produkFuture;

  @override
  void initState() {
    super.initState();
    _produkFuture = ProdukBloc.getProduk();
  }

  void _muatUlangProduk() {
    setState(() {
      _produkFuture = ProdukBloc.getProduk();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Katalog Produk')),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Profil'),
              trailing: const Icon(Icons.person),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilPage()),
                );
              },
            ),
            ListTile(
              title: const Text('Logout'),
              trailing: const Icon(Icons.logout),
              onTap: () async {
                await LogoutBloc.logout();
                if (!context.mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<Produk>>(
        future: _produkFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Gagal memuat katalog produk',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _muatUlangProduk,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListProdukPembeli(
            list: snapshot.data ?? [],
            onChanged: _muatUlangProduk,
          );
        },
      ),
    );
  }
}

class ListProdukPembeli extends StatelessWidget {
  final List<Produk> list;
  final VoidCallback? onChanged;

  const ListProdukPembeli({super.key, required this.list, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, i) {
        return ItemProdukPembeli(produk: list[i], onChanged: onChanged);
      },
    );
  }
}

class ItemProdukPembeli extends StatelessWidget {
  final Produk produk;
  final VoidCallback? onChanged;

  const ItemProdukPembeli({super.key, required this.produk, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final persediaan = produk.persediaan ?? 0;

    return GestureDetector(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukPembeliDetail(produk: produk),
          ),
        );
        if (context.mounted && result == true) {
          onChanged?.call();
        }
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              produk.gambar != null && produk.gambar!.isNotEmpty
                  ? Image.network(
                      produk.gambar!,
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,
                    )
                  : const Icon(Icons.image_not_supported, size: 80),
              const SizedBox(height: 12),
              Text(
                produk.namaProduk ?? "Tanpa Nama",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                "Harga: ${produk.harga.toString()}",
                style: const TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                persediaan > 0 ? "Tersedia: $persediaan" : "Stok habis",
                style: TextStyle(
                  fontSize: 16,
                  color: persediaan > 0 ? Colors.grey : Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
