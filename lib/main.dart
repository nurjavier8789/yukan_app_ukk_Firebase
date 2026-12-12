import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'misc/fonts.dart';
import 'landing_page.dart';
import 'firebase_options.dart';
import 'misc/firestore_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await cekKoneksiFirestore();

  try {
    final service = KantinFirestoreService();
    await service.tambahDataAwal();                                  // CREATE
    await service.bacaDaftarMenu();                                  // READ
    await service.updateStatusOrder('ORD-20261212-01', 'Selesai');   // UPDATE
    await service.jalankanAgregasiPenjualan();                       // AGGREGATE
    await service.hapusMenu('MNU02');                                // DELETE
  } catch (e) {
    debugPrint('TERJADI ERROR: $e');
  }

  runApp(const Bridge());
}

Future<void> cekKoneksiFirestore() async {
  try {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    final QuerySnapshot snapshot = await firestore.collection('stan').limit(1).get();

    debugPrint('Koneksi ke Cloud Firestore BERHASIL!');
    debugPrint('Status koleksi stan terdeteksi: ${snapshot.docs.isNotEmpty ? "Tersedia (${snapshot.docs.first.id})" : "Kosong"}');
  } catch (e) {
    debugPrint('Koneksi ke Cloud Firestore GAGAL: $e');
  }
}

class Bridge extends StatelessWidget {
  const Bridge({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainApp(),
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => LandingPage()), (route) => false);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Yukan!",
        home: Scaffold(
        body: Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Yukan!", style: Fonts().googleSansBold(Colors.black, 32),),
              Text("Yuk Kantin!", style: Fonts().googleSansRegular(Colors.black, 24),),
            ],
          ),
        ),
      ),
    );
  }
}
