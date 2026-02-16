import 'package:flutter/material.dart';
import 'package:folder/core/utlis/asstes.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(AsstesData.logo),
        SizedBox(height: 4),
        const Text('Read Free Books', textAlign: TextAlign.center),
      ],
    );
  }
}
