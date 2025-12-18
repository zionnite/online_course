import 'package:flutter/material.dart';

Color backgroundColor = const Color(0xfF003C43);
Color primaryDarkColor = Color(0xff003C43);
Color primaryColor = Color(0xff135D66);
Color secondaryColor = Color(0xff77B0AA);
Color accentColor = Color(0xffE3FEF7);
Color accentColorLight = Color(0xffE3FEF7);
Color colorWhite = Colors.white;
Color colorBlack = Colors.black;
Color colorBlack54 = Colors.black54;
Color colorGrey = Colors.grey;
Color colorGrey50 = Colors.grey.shade50;
Color colorGrey100 = Colors.grey.shade100;
Color colorGrey200 = Colors.grey.shade200;
Color colorGrey300 = Colors.grey.shade300;
Color colorGrey400 = Colors.grey.shade400;
Color colorGrey500 = Colors.grey.shade500;
Color colorGrey600 = Colors.grey.shade600;
Color colorGrey700 = Colors.grey.shade700;
Color colorGrey800 = Colors.grey.shade800;
Color colorGrey900 = Colors.grey.shade900;
Color checkOutBtnColor = Color(0xff2A977D);
Color colorYellow = Colors.yellow.shade900;
Color colorOrangeAccent = Colors.orangeAccent;
Color colorBlack45 = Colors.black45;
Color colorRed = Colors.red;
Color colorRed50 = Colors.red.shade50;
Color colorRed100 = Colors.red.shade100;
Color colorRed200 = Colors.red.shade200;
Color colorRed300 = Colors.red.shade300;
Color colorRed400 = Colors.red.shade400;
Color colorRed500 = Colors.red.shade500;
Color colorRed600 = Colors.red.shade600;
Color colorRed700 = Colors.red.shade700;
Color colorRed800 = Colors.red.shade800;
Color colorRed900 = Colors.red.shade900;
Color settingBackgroundColor = const Color(0xfFE9EBEA);

List<dynamic> splitColorList = [];
colorFromRbgHex(String hex, {Color defaultColor = Colors.white}) {
  try {
    if (hex.isEmpty) {
      return defaultColor;
    }

    if (hex.startsWith('(0x')) {
      hex = hex.split('(0x')[1].split(')')[0];
    } else if (hex.startsWith('0x')) {
      hex = hex.split('0x')[1];
    } else if (hex.startsWith('#')) {
      hex = hex.split('#')[1];
    }

    var r = int.parse(hex.substring(0, 2), radix: 16);
    var g = int.parse(hex.substring(2, 4), radix: 16);
    var b = int.parse(hex.substring(4, 6), radix: 16);
    var opacity = hex.length == 8
        ? int.parse(hex.substring(6, 8), radix: 16) / 255
        : 1.0;

    splitColorList.add(Color.fromRGBO(r, g, b, opacity));
    return Color.fromRGBO(r, g, b, opacity);
  } catch (e) {
    return _flutterColor(hex);
  }
}

_flutterColor(color) {
  String stringColor = "$color";
  String valueString = stringColor
      .split('(0x')[1]
      .split(')')[0]; // kind of hacky..
  int value = int.parse(valueString, radix: 16);
  Color otherColor = new Color(value);
  return otherColor;
}
