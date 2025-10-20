import 'package:ekoseller/core/constant/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

final lightTheme = ThemeData.light(
  useMaterial3: true,
).copyWith(
  primaryColor: AppColor.primaryColor,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primaryColor),
  textTheme: ThemeData.light().textTheme.apply(
    fontFamily: 'Lato',
  ),
  inputDecorationTheme: InputDecorationTheme(
    fillColor: Colors.transparent,
    filled: false,
    contentPadding: EdgeInsets.symmetric(
      vertical: 16.73.h,
      horizontal: 15.w,
    ),
  )
);