
import 'package:flutter/material.dart';

void main(){
  runApp(MyBookly());
}
class MyBookly extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashView(),
    );
  }
}
