import 'package:material_ui/material_ui.dart';

import '../misc/styles.dart';
import '../misc/fonts.dart';

import 'register_role/regis_siswa.dart';
import 'register_role/regis_stan.dart';
import '../landing_page.dart';
import '../login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final forming = GlobalKey<FormState>();

  final inputName = TextEditingController();
  final inputUser = TextEditingController();

  String role = "siswa";

  @override
  void dispose() {
    inputName.dispose();
    inputUser.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(226, 255, 211, 1.0),
      body: SafeArea(
        child: Align(
          alignment: Alignment.center,
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Daftar", style: Fonts().googleSansBold(Colors.black, 32)),
                  SizedBox(height: 24),
                  Form(
                    key: forming,
                    child: Container(
                      margin: EdgeInsets.only(right: 24, left: 24),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: inputName,
                            validator: (value) {
                              if (value == null ||  value.isEmpty) {
                                return 'Harap Masukkan Nama';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.emailAddress,
                            cursorRadius: Radius.circular(69),
                            decoration: const InputDecoration(
                              labelText: "Nama Lengkap",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(14))
                              ),
                            ),
                            onTapOutside: (event) {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                          ),

                          SizedBox(height: 12),

                          TextFormField(
                            controller: inputUser,
                            validator: (value) {
                              if (value == null ||  value.isEmpty) {
                                return 'Harap Masukkan Username';
                              }
                              return null;
                            },
                            cursorRadius: Radius.circular(69),
                            decoration: const InputDecoration(
                              labelText: "Username",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(14))
                              ),
                            ),
                            onTapOutside: (event) {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                          ),

                          SizedBox(height: 16),
                          Text("Pilih Role", style: Fonts().googleSansBold(Colors.black, 18)),
                          SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                width: 150,
                                child: ListTile(
                                  leading: Radio<String>(
                                    value: "siswa",
                                    groupValue: role,
                                    onChanged: (value) {
                                      setState(() {
                                        role = value!;
                                      });
                                    },
                                  ),
                                  title: Text("Siswa", style: Fonts().googleSansRegular(Colors.black, 16)),
                                ),
                              ),

                              SizedBox(
                                width: 190,
                                child: ListTile(
                                  leading: Radio<String>(
                                    value: "admin_stan",
                                    groupValue: role,
                                    onChanged: (value) {
                                      setState(() {
                                        role = value!;
                                      });
                                    },
                                  ),
                                  title: Text("Pemilik Stan", style: Fonts().googleSansRegular(Colors.black, 16)),
                                ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (forming.currentState!.validate()) {
                                      if (role == "siswa") {
                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegisterSiswa(namaSiswa: inputName.text, username: inputUser.text)));
                                      } else if (role == "admin_stan") {
                                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegisterStanAdmin(namaPemilik: inputName.text, username: inputUser.text,)));
                                      }
                                    }
                                  },
                                  style: Style().buttonCustom(Colors.blueAccent, Colors.white, 18, FontWeight.bold),
                                  child: Text("Berikutnya"),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(top: 8),
                                width: MediaQuery.of(context).size.width,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LandingPage()), (route) => false);
                                  },
                                  style: Style().buttonCustom(Colors.red, Colors.white, 18, FontWeight.bold),
                                  child: Text("Kembali ke beranda"),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          Text("Sudah punya akun?", textAlign: TextAlign.center, style: Fonts().googleSansRegular(Colors.black, 16)),
                          SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LoginPage()), (route) => false);
                            },
                            style: Style().buttonCustom(Color.fromRGBO(47, 218, 0, 1.0), Colors.white, 18, FontWeight.bold),
                            child: Text("Masuk!"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
