import 'package:material_ui/material_ui.dart';

import 'fonts.dart';

class Style {
  ButtonStyle buttonDefaultColor(double fontSize, FontWeight tebalFont) {
    return ElevatedButton.styleFrom(
      backgroundColor: Color.fromARGB(255, 218, 131, 0),
      foregroundColor: Colors.white,
      textStyle: Fonts().googleSansCustom(Colors.white, fontSize, tebalFont),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  ButtonStyle buttonCustom(Color warnaBG, Color warnaFont, double fontSize, FontWeight tebalFont) {
    return ElevatedButton.styleFrom(
      backgroundColor: warnaBG,
      foregroundColor: warnaFont,
      textStyle: Fonts().googleSansCustom(warnaFont, fontSize, tebalFont),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  ButtonStyle buttonCustomSize(Color warnaBG, Color warnaFont, double fontSize, FontWeight tebalFont, double panjang, double tinggi) {
    return ElevatedButton.styleFrom(
      fixedSize: Size(panjang, tinggi),
      backgroundColor: warnaBG,
      foregroundColor: warnaFont,
      textStyle: Fonts().googleSansCustom(warnaFont, fontSize, tebalFont),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
