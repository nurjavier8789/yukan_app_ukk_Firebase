import 'package:material_ui/material_ui.dart';

import 'register_page/regis_page_1.dart';
import 'login_page.dart';

import 'misc/styles.dart';
import 'misc/fonts.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 172, 65, 1.0),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Selamat datang di Ngantin!", style: Fonts().googleSansBold(Colors.white, 40), textAlign: TextAlign.center),
              Text("Silahkan masuk atau daftar jika tidak punya akun!", style: Fonts().googleSansBold(Colors.white, 24), textAlign: TextAlign.center),
              SizedBox(height: 24),
              Container(
                margin: EdgeInsets.only(right: 32, left: 32),
                height: 48,
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => LoginPage()));
                  },
                  style: Style().buttonCustom(Colors.blueAccent, Colors.white, 20, FontWeight.bold),
                  child: Text("Masuk"),
                ),
              ),
              SizedBox(height: 12),
              Container(
                margin: EdgeInsets.only(right: 32, left: 32),
                height: 48,
                width: MediaQuery.of(context).size.width,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegisterPage()));
                  },
                  style: Style().buttonCustom(Color.fromRGBO(231, 0, 0, 1), Colors.white, 20, FontWeight.bold),
                  child: Text("Daftar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}