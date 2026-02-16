import 'package:flutter/material.dart';
import 'package:folder/core/utlis/asstes.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [const Spacer(), Image.asset(AsstesData.logo), const Spacer()],
    );
  }
}
