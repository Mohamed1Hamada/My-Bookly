import 'package:dartz/dartz.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/core/errors/failure.dart';

abstract class SearchRepo {
  Future<Either<Failure, List<BookModel>>> fetchSearchResult(String query);
}
