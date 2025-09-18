import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'app_colors.dart';

class AppStyles {
  static TextStyle logoTextStyle() => GoogleFonts.spaceGrotesk(
      fontSize: 26.sp, fontWeight: FontWeight.bold, color: kPrimaryColor);
  static TextStyle logoSubtitleTextStyle() => GoogleFonts.spaceGrotesk(
      fontSize: 18.sp, fontWeight: FontWeight.bold, color: kWhiteColor);
  static TextStyle splashScreenTextStyle() => GoogleFonts.montserrat(
      fontSize: 27.sp, fontWeight: FontWeight.bold, color: kWhiteColor);
  static TextStyle headingTextStyle() => GoogleFonts.montserrat(
      fontSize: 24.sp, fontWeight: FontWeight.w500, color: kPrimaryColor);
  static TextStyle subHeadingTextStyle() => GoogleFonts.montserrat(
      fontSize: 16.sp, fontWeight: FontWeight.normal, color: kWhiteColor);
  static TextStyle titleTextStyle() => GoogleFonts.montserrat(
      fontSize: 21.sp, fontWeight: FontWeight.w500, color: kWhiteColor);
  static TextStyle hintTextStyle() => GoogleFonts.montserrat(
      fontSize: 14.sp, fontWeight: FontWeight.w500, color: kHintColor, letterSpacing: -0.003);
  static TextStyle inputTextStyle() => GoogleFonts.montserrat(
      fontSize: 15.sp, fontWeight: FontWeight.w500, color: kSecondaryColor);
  static TextStyle normalTextStyle() => GoogleFonts.montserrat(
      fontSize: 13.sp, fontWeight: FontWeight.w500, color: kWhiteColor);
  static TextStyle buttonTextStyle() => GoogleFonts.montserrat(
      fontSize: 18.sp, fontWeight: FontWeight.w600, color: kButtonTextColor);
  static TextStyle appbarTextStyle() => GoogleFonts.montserrat(
      fontSize: 18.sp, fontWeight: FontWeight.w700, color: kWhiteColor);
  static TextStyle textfieldsErrorTextStyle() =>  GoogleFonts.montserrat(
       color: kRedColor, fontSize: 11.sp);
  static TextStyle pricingTextStyle() =>  GoogleFonts.inter(
       color: kWhiteColor, fontSize: 14.sp);
  
  
}

double getWidth(double pixelValue) {
  double baseScreenWidth = 393.0;
  return (pixelValue / baseScreenWidth) * 100.w;
}

double getHeight(double pixelValue) {
  double baseScreenHeight = 901.0;
  return (pixelValue / baseScreenHeight) * 100.h;
}
