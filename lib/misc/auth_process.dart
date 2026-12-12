import 'package:material_ui/material_ui.dart';

import 'package:shared_preferences/shared_preferences.dart';

// import 'fonts.dart';
// import '../login_page.dart';
// import '../loggedIn/userData.dart';
// import '../loggedIn/fetchingData.dart';
// import '../loggedIn/siswa/overlay.dart';
// import '../loggedIn/admin/overlay.dart';

class Auth {
  login(String username, String password, context) async {
    final prefs = await SharedPreferences.getInstance();

    prefs.setString("username", username);
    prefs.setString("password", password);
  }

  registerSiswa(String namaSiswa, String alamat, String telp, String username, String password, String filePath, BuildContext context) async {
  }

  registerStan(String namaPemilik, String namaStan, String telp, String username, String password, BuildContext context) async {
  }
}
