import 'package:flutter/material.dart';
import 'package:folder/Features/Home/presentation/view/widgets/newest_books_list_view.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_app_bar.dart';
import 'package:folder/Features/Home/presentation/view/widgets/featured_books_list_view.dart';
import 'package:folder/constants.dart';
import 'package:folder/core/utlis/styles.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: const CustomAppBar(),
              ),
              const FeaturedBooksListView(),
              const SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child:  Text(
                  'Newest Books',
                  style: Styles.textStyle20.copyWith(fontFamily: kGtSectraFine),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        const SliverFillRemaining(
          child:  Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.0),
            child: NewsetBooksListView(),
          ),
        ),
      ],
    );
  }
}
