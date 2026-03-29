import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/Features/search/data/repo/search_repo.dart';
import 'package:folder/core/errors/failure.dart';
import 'package:folder/core/utlis/api_service.dart';

class SearchRepoImpl implements SearchRepo {
  ApiService apiService;
  SearchRepoImpl(this.apiService);
  @override
  Future<Either<Failure, List<BookModel>>> fetchSearchResult(
    String query,
  ) async {
    try {
      var data = await apiService.get(
        endPoint: 'volumes?q=$query&filter=free-ebooks&maxResults=10',
      );
      List<BookModel> books = [];
      for (var item in data['items']) {
        books.add(BookModel.fromJson(item));
      }
      return Right(books);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
    }
    return Left(ServerFailure((e.toString())));
  }
}
