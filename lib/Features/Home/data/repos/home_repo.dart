import 'package:dartz/dartz.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/core/errors/failure.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookModel>>> fetchNewsetBooks();
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks();
  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({required String category});

}
