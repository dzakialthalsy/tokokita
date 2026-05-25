import 'package:flutter/material.dart';
import 'package:tokokita/bloc/produk_bloc.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/widget/warning_dialog.dart';

class ProdukForm extends StatefulWidget {
  final Produk? produk;

  const ProdukForm({super.key, this.produk});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "TAMBAH PRODUK";
  String tombolSubmit = "SIMPAN";

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();
  final _persediaanProdukTextboxController = TextEditingController();
  final _gambarProdukTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  void isUpdate() {
    if (widget.produk != null) {
      judul = "UBAH PRODUK";
      tombolSubmit = "UBAH";
      _kodeProdukTextboxController.text = widget.produk!.kodeProduk ?? '';
      _namaProdukTextboxController.text = widget.produk!.namaProduk ?? '';
      _hargaProdukTextboxController.text =
          widget.produk!.harga?.toString() ?? '';
      _persediaanProdukTextboxController.text =
          widget.produk!.persediaan?.toString() ?? '0';
      _gambarProdukTextboxController.text = widget.produk!.gambar ?? '';
    } else {
      judul = "TAMBAH PRODUK";
      tombolSubmit = "SIMPAN";
    }
  }

  @override
  void dispose() {
    _kodeProdukTextboxController.dispose();
    _namaProdukTextboxController.dispose();
    _hargaProdukTextboxController.dispose();
    _persediaanProdukTextboxController.dispose();
    _gambarProdukTextboxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _kodeProdukTextField(),
                _namaProdukTextField(),
                _hargaProdukTextField(),
                _persediaanProdukTextField(),
                _gambarProdukTextField(),
                _buttonSubmit(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //Membuat Textbox Kode Produk
  Widget _kodeProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kode Produk"),
      keyboardType: TextInputType.text,
      controller: _kodeProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Kode Produk harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Nama Produk
  Widget _namaProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      keyboardType: TextInputType.text,
      controller: _namaProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Nama Produk harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Harga Produk
  Widget _hargaProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
      controller: _hargaProdukTextboxController,
      validator: (value) {
        final harga = int.tryParse(value ?? '');
        if (value == null || value.isEmpty) {
          return "Harga harus diisi";
        }
        if (harga == null) {
          return "Harga harus berupa angka";
        }
        if (harga < 0) {
          return "Harga tidak boleh kurang dari 0";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Persediaan Produk
  Widget _persediaanProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Persediaan"),
      keyboardType: TextInputType.number,
      controller: _persediaanProdukTextboxController,
      validator: (value) {
        final persediaan = int.tryParse(value ?? '');
        if (value == null || value.isEmpty) {
          return "Persediaan harus diisi";
        }
        if (persediaan == null) {
          return "Persediaan harus berupa angka";
        }
        if (persediaan < 0) {
          return "Persediaan tidak boleh kurang dari 0";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Gambar Produk
  Widget _gambarProdukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Gambar"),
      keyboardType: TextInputType.text,
      controller: _gambarProdukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Gambar harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Tombol Simpan/Ubah
  Widget _buttonSubmit() {
    return OutlinedButton(
      onPressed: _isLoading
          ? null
          : () {
              var validate = _formKey.currentState!.validate();
              if (validate) {
                if (widget.produk != null) {
                  //kondisi update produk
                  ubah();
                } else {
                  //kondisi tambah produk
                  simpan();
                }
              }
            },
      child: Text(_isLoading ? "MENYIMPAN..." : tombolSubmit),
    );
  }

  Future<void> simpan() async {
    setState(() {
      _isLoading = true;
    });

    try {
      Produk createProduk = Produk(
        kodeProduk: _kodeProdukTextboxController.text,
        namaProduk: _namaProdukTextboxController.text,
        harga: int.parse(_hargaProdukTextboxController.text),
        persediaan: int.parse(_persediaanProdukTextboxController.text),
        gambar: _gambarProdukTextboxController.text,
      );
      await ProdukBloc.addProduk(produk: createProduk);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (BuildContext context) => const WarningDialog(
          description: "Simpan gagal, silahkan coba lagi",
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> ubah() async {
    setState(() {
      _isLoading = true;
    });

    try {
      Produk updateProduk = Produk(
        id: widget.produk!.id,
        kodeProduk: _kodeProdukTextboxController.text,
        namaProduk: _namaProdukTextboxController.text,
        harga: int.parse(_hargaProdukTextboxController.text),
        persediaan: int.parse(_persediaanProdukTextboxController.text),
        gambar: _gambarProdukTextboxController.text,
      );
      await ProdukBloc.updateProduk(produk: updateProduk);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (BuildContext context) => const WarningDialog(
          description: "Permintaan ubah data gagal, silahkan coba lagi",
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
