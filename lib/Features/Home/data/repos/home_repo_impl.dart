import 'package:dartz/dartz.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/Features/Home/data/repos/home_repo.dart';
import 'package:folder/core/errors/failure.dart';
import 'package:folder/core/utlis/api_service.dart';

class HomeRepoImpl implements HomeRepo {
  ApiService apiService;
  HomeRepoImpl(this.apiService);
  @override
  Future<Either<Failure, List<BookModel>>> fetchNewsetBooks() async {
    try {
      var data = await apiService.get(
        endPoint:
            'volumes?Filter=free-ebooks&q=subject:Programming &Sorting=newest',
      );
      List<BookModel> books = [];
      for (var item in data['items']) {
        books.add(BookModel.fromJson(item));
      }
      return Right(books);
    } on Exception catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks() {
    // TODO: implement fetchFeaturedBooks
    throw UnimplementedError();
  }
}
