import 'package:flutter/material.dart';
import 'package:tokokita/helpers/user_info.dart';
import 'package:tokokita/ui/profil_edit.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  late Future<Map<String, dynamic>> _profilFuture;

  @override
  void initState() {
    super.initState();
    _profilFuture = getProfil();
  }

  Future<Map<String, dynamic>> getProfil() async {
    return {
      'email': await UserInfo().getUserEmail(),
      'nama': await UserInfo().getUserNama(),
      'no_hp': await UserInfo().getUserNoHp(),
      'alamat': await UserInfo().getUserAlamat(),
      'tanggal_lahir': await UserInfo().getUserTanggalLahir(),
      'foto': await UserInfo().getUserFoto(),
    };
  }

  String teksProfil(dynamic value) {
    if (value == null) {
      return '';
    }

    final text = value.toString();
    return text == 'null' ? '' : text;
  }

  Future<void> bukaEditProfil() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilEdit()),
    );

    if (!mounted) return;
    if (result == true) {
      setState(() {
        _profilFuture = getProfil();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          IconButton(icon: const Icon(Icons.edit), onPressed: bukaEditProfil),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _profilFuture,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;

            return Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Card(
                    elevation: 4, // bayangan
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Foto profil
                          data['foto'] != null &&
                                  data['foto'].toString().isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.network(
                                    data['foto'],
                                    width: 100,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Icon(
                                  Icons.person,
                                  size: 100,
                                  color: Colors.grey,
                                ),

                          const SizedBox(height: 12),

                          Text(
                            data['nama'] ?? "Tanpa Nama",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 200, width: 600),

                          Text("Email: ${teksProfil(data['email'])}"),
                          Text("No HP: ${teksProfil(data['no_hp'])}"),
                          Text("Alamat: ${teksProfil(data['alamat'])}"),
                          Text(
                            "Tanggal Lahir: ${teksProfil(data['tanggal_lahir'])}",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
