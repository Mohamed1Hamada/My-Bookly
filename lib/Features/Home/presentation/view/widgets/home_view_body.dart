import 'package:flutter/material.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_app_bar.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [const CustomAppBar(), const SizedBox(height: 20)]);
  }
}
