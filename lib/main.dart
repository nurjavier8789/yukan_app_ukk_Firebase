import 'package:material_ui/material_ui.dart';

import 'misc/fonts.dart';
import 'landing_page.dart';

void main() {
  runApp(const Bridge());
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
