class Login {
  int? code;
  bool? status;
  String? token;
  int? userID;
  String? userEmail;
  String? userNama;
  String? userNoHp;
  String? userAlamat;
  String? userTanggalLahir;
  String? userFoto;
  String? userRole;

  Login({
    this.code,
    this.status,
    this.token,
    this.userID,
    this.userEmail,
    this.userNama,
    this.userNoHp,
    this.userAlamat,
    this.userTanggalLahir,
    this.userFoto,
    this.userRole,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    final user = (obj['data']?['user'] as Map<String, dynamic>?);
    final userIdRaw = user?['id'];
    final userId = userIdRaw is int
        ? userIdRaw
        : int.tryParse(userIdRaw?.toString() ?? '');

    return Login(
      code: obj['code'],
      status: obj['status'],
      token: obj['data']['token'],
      userID: userId,
      userEmail: user?['email']?.toString(),
      userNama: user?['nama']?.toString(),
      userNoHp: user?['no_hp']?.toString(),
      userAlamat: user?['alamat']?.toString(),
      userTanggalLahir: user?['tanggal_lahir']?.toString(),
      userFoto: user?['foto']?.toString(),
      userRole: user?['role']?.toString() ?? 'pembeli',
    );
  }
}
