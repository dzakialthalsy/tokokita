import 'package:flutter/material.dart';
import 'package:tokokita/helpers/user_info.dart';

class ProfilEdit extends StatefulWidget {
  const ProfilEdit({super.key});

  @override
  State<ProfilEdit> createState() => _ProfilEditState();
}

class _ProfilEditState extends State<ProfilEdit> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _noHpController = TextEditingController();
  final _alamatController = TextEditingController();
  final _tanggalLahirController = TextEditingController();
  final _fotoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getProfil();
  }

  Future<void> getProfil() async {
    _namaController.text = await UserInfo().getUserNama() ?? '';
    _noHpController.text = await UserInfo().getUserNoHp() ?? '';
    _alamatController.text = await UserInfo().getUserAlamat() ?? '';
    _tanggalLahirController.text = await UserInfo().getUserTanggalLahir() ?? '';
    _fotoController.text = await UserInfo().getUserFoto() ?? '';
  }

  Future<void> simpan() async {
    if (!_formKey.currentState!.validate()) return;

    await UserInfo().setUserNama(_namaController.text);
    await UserInfo().setUserNoHp(_noHpController.text);
    await UserInfo().setUserAlamat(_alamatController.text);
    await UserInfo().setUserTanggalLahir(_tanggalLahirController.text);
    await UserInfo().setUserFoto(_fotoController.text);

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _noHpController.dispose();
    _alamatController.dispose();
    _tanggalLahirController.dispose();
    _fotoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama harus diisi';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _noHpController,
                  decoration: const InputDecoration(labelText: 'No HP'),
                  keyboardType: TextInputType.phone,
                ),
                TextFormField(
                  controller: _alamatController,
                  decoration: const InputDecoration(labelText: 'Alamat'),
                ),
                TextFormField(
                  controller: _tanggalLahirController,
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Lahir',
                    hintText: 'YYYY-MM-DD',
                  ),
                ),
                TextFormField(
                  controller: _fotoController,
                  decoration: const InputDecoration(labelText: 'Foto URL'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: simpan, child: const Text('SIMPAN')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
