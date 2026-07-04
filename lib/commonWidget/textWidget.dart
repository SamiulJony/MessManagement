import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mess_management/commonWidget/color.dart';

/// Reusable text builders — mirrors the Dealer app's TextCommonWidget API.
class TextCommonWidget {
  final colorclass = ColorCommonWidget();

  myCustomeText(String text, Color color, double fontSize, FontWeight fontWeight) {
    return Text(
      text,
      style: TextStyle(fontWeight: fontWeight, fontSize: fontSize, color: color),
      overflow: TextOverflow.fade,
    );
  }

  myCustomeWorksansText(String text, Color color, double fontSize, FontWeight fontWeight) {
    return Text(
      text,
      style: GoogleFonts.workSans(fontWeight: fontWeight, fontSize: fontSize, color: color),
      overflow: TextOverflow.fade,
    );
  }

  myCustomePoppinsText(String text, Color color, double fontSize, FontWeight fontWeight) {
    return Text(
      text,
      style: GoogleFonts.poppins(fontWeight: fontWeight, fontSize: fontSize, color: color),
      overflow: TextOverflow.fade,
    );
  }

  myCustomeGF18(String text) {
    return Text(text, style: GoogleFonts.roboto(fontSize: 18), overflow: TextOverflow.fade);
  }

  myworkSans18(String text, Color color, FontWeight fontWeight) =>
      _workSans(text, color, 18, fontWeight);
  myworkSans16(String text, Color color, FontWeight fontWeight) =>
      _workSans(text, color, 16, fontWeight);
  myworkSans14(String text, Color color, FontWeight fontWeight) =>
      _workSans(text, color, 14, fontWeight);
  myworkSans12(String text, Color color, FontWeight fontWeight) =>
      _workSans(text, color, 12, fontWeight);

  _workSans(String text, Color color, double size, FontWeight fontWeight) {
    return Text(
      text,
      style: GoogleFonts.workSans(fontWeight: fontWeight, fontSize: size, color: color),
      overflow: TextOverflow.fade,
    );
  }

  myPoppins18(String text, Color color, FontWeight fontWeight) =>
      _poppins(text, color, 18, fontWeight);
  myPoppins16(String text, Color color, FontWeight fontWeight) =>
      _poppins(text, color, 16, fontWeight);
  myPoppins14(String text, Color color, FontWeight fontWeight) =>
      _poppins(text, color, 14, fontWeight);
  myPoppins12(String text, Color color, FontWeight fontWeight) =>
      _poppins(text, color, 12, fontWeight);
  myPoppins10(String text, Color color, FontWeight fontWeight) =>
      _poppins(text, color, 10, fontWeight);

  _poppins(String text, Color color, double size, FontWeight fontWeight) {
    return Text(
      text,
      style: GoogleFonts.poppins(fontWeight: fontWeight, fontSize: size, color: color),
      overflow: TextOverflow.fade,
    );
  }
}
