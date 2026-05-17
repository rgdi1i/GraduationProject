import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../appcubit/app_cubit.dart';

class StyleManager {
  // --- الألوان المستخرجة من الهوية (اللوجو) ---
  static const Color primaryGreen = Color(0xFF66BB6A); // أخضر اللوجو
  static const Color darkGreen = Color(0xFF2E4D32);    // الأخضر الغامق للنصوص
  static const Color lightBg = Color(0xFFF8FAF8);      // خلفية التطبيق
  static const Color dangerRed = Color(0xFFE57373);    // للتحذيرات والشكاوى
  static const Color subtitleGrey = Color(0xFF757575); // للنصوص الثانوية

  // --- دالة إنشاء النص الاحترافي ---
  static TextStyle getTextStyle({
    required BuildContext context,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    var color = Colors.black,
    double? height,
  }) {
    // الوصول للغة من الكيوبيت
    final bool isEng = AppCubit.get(context).isEnglish;

    if (isEng) {
      // استايل الإنجليزي (Lexend)
      return GoogleFonts.lexend(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    } else {
      // استايل العربي (Cairo) - قمة الفخامة مع اللوجو بتاعك
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        // العربي يحتاج ارتفاع سطر أكبر لراحة العين (Default 1.4)
        height: height ?? 1.4,
      );
    }
  }

  // --- قوالب جاهزة (Shortcut Styles) لتوفير الوقت ---

  // استايل العناوين الكبيرة
  static TextStyle titleStyle(BuildContext context) => getTextStyle(
    context: context,
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: darkGreen,
  );

  // استايل النصوص الفرعية
  static TextStyle bodyStyle(BuildContext context) => getTextStyle(
    context: context,
    fontSize: 14,
    color: subtitleGrey,
  );

  // استايل أزرار التطبيق
  static TextStyle buttonStyle(BuildContext context) => getTextStyle(
    context: context,
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}