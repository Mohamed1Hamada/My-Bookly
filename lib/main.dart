import 'package:flutter/material.dart';
import 'package:folder/Features/Splash/presentation/views/splash_view.dart';
import 'package:folder/constants.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const Bookly());
}

class Bookly extends StatelessWidget {
  const Bookly({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: kPrimaryColor),

      home: const SplashView(),
    );
  }
}
