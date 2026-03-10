import 'package:flutter/material.dart';
import 'package:folder/core/utlis/styles.dart';

class BookRating extends StatelessWidget {
  const BookRating({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, color: Color(0xFFFFDD4F)),
        const SizedBox(width: 6.3),
        const Text('4.8', style: Styles.textStyle16),
        const SizedBox(width: 5),
        Text(
          '(2640)',
          style: Styles.textStyle14.copyWith(color: const Color(0xFF707070)),
        ),
      ],
    );
  }
}
