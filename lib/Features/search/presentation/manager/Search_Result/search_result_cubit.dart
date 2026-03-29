import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/Features/search/data/repo/search_repo.dart';

part 'search_result_state.dart';

class SearchResultCubit extends Cubit<SearchResultState> {
  SearchResultCubit(this.searchRepo) : super(SearchResultInitial());
  final SearchRepo searchRepo;
  Future<void> fetchSearchResult({required String query}) async {
    emit(SearchResultLoading());
    var result = await searchRepo.fetchSearchResult(query);
    result.fold(
      (failure) {
        emit(SearchResultFailure(failure.errorMessage));
      },
      (books) {
        emit(SearchResultSuccess(books));
      },
    );
  }
}
