import 'package:flutter/material.dart';
import 'package:folder/core/utlis/styles.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget(this.errorMessage, {super.key});
  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        errorMessage,
        style: Styles.textStyle18,
        textAlign: TextAlign.center,
      ),
    );
  }
}
