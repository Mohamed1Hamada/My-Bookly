import 'package:flutter/material.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_app_bar.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_list_view_item.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomAppBar(),
        const SizedBox(height: 20),
        const CustomListViewItem(),
      ],
    );
  }
}
