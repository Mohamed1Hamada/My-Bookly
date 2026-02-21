import 'package:flutter/material.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_app_bar.dart';

import 'package:folder/Features/Home/presentation/view/widgets/featured_books_list_view.dart';
import 'package:folder/constants.dart';
import 'package:folder/core/utlis/assets.dart';
import 'package:folder/core/utlis/styles.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomAppBar(),
          FeaturedBooksListView(),
          const SizedBox(height: 40),
          Text(
            'Best Seller ',
            style: Styles.textStyle20.copyWith(fontFamily: kGtSectraFine),
          ),
          const SizedBox(height: 20),
          const BestSellerListViewItem(),
        ],
      ),
    );
  }
}

class BestSellerListViewItem extends StatelessWidget {
  const BestSellerListViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 2.5 / 4,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.all(Radius.circular(16)),
                image: DecorationImage(
                  image: AssetImage(AssetsData.test),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
