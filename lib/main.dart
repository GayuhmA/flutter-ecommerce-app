import 'package:ecommerce_app/controllers/theme_contoller.dart';
import 'package:ecommerce_app/utils/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

void main() async{
  await GetStorage.init();
  Get.put(ThemeContoller());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeContoller = Get.find<ThemeContoller>();
    return GetMaterialApp(
      title: 'Fashion Store',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeContoller.theme,
      defaultTransition: Transition.fade,
    );
  }
}