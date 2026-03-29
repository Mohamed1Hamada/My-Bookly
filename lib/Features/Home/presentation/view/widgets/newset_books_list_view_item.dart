import 'package:flutter/material.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/Features/Home/presentation/view/widgets/book_rating.dart';
import 'package:folder/Features/Home/presentation/view/widgets/custom_book_image.dart';
import 'package:folder/core/utlis/app_router.dart';
import 'package:folder/core/utlis/styles.dart';
import 'package:go_router/go_router.dart';

class NewsetBooksListViewItem extends StatelessWidget {
  const NewsetBooksListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        GoRouter.of(context).push(AppRouter.kBookDetailsView, extra: bookModel);
      }, 
      child: SizedBox(
        height: 125,
        child: Row(
          children: [
            CustomBookImage(
              imageUrl: bookModel.volumeInfo.imageLinks?.thumbnail ?? '',
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .5,
                    child: Text(
                      bookModel.volumeInfo.title!,
                      textAlign: TextAlign.start,
                      style: Styles.textStyle20.copyWith(
                        fontFamily: 'GtSectraFine',
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    bookModel.volumeInfo.authors?[0] ?? 'Unknown Author',
                    style: Styles.textStyle14,
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        'Free',
                        style: Styles.textStyle16.copyWith(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'GtSectraFine',
                        ),
                      ),
                      const Spacer(),
                      BookRating(),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
