import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  Future setToken(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('token', value);
  }

  Future<String?> getToken() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('token');
  }

  Future setUserId(int value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setInt('userId', value);
  }

  Future<int?> getUserId() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('userId');
  }

  Future setUserEmail(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('email', value);
  }

  Future<String?> getUserEmail() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('email');
  }

  Future setUserNama(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('nama', value);
  }

  Future<String?> getUserNama() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nama');
  }

  Future setUserNoHp(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('no_hp', value);
  }

  Future<String?> getUserNoHp() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('no_hp');
  }

  Future setUserAlamat(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('alamat', value);
  }

  Future<String?> getUserAlamat() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('alamat');
  }

  Future setUserTanggalLahir(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('tanggal_lahir', value);
  }

  Future<String?> getUserTanggalLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('tanggal_lahir');
  }

  Future setUserFoto(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('foto', value);
  }

  Future<String?> getUserFoto() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('foto');
  }

  Future setUserRole(String value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.setString('role', value);
  }

  Future<String?> getUserRole() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('role');
  }

  Future logout() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
  }
}
