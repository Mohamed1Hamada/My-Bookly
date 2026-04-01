
import 'package:equatable/equatable.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';

sealed class NewestBooksState extends Equatable {
  const NewestBooksState();

  @override
  List<Object> get props => [];
}

final class NewestBooksInitial extends NewestBooksState {}
final class NewestBooksLoading extends NewestBooksState {}
final class NewestBooksSuccess extends NewestBooksState {
  final List<BookModel> books;
  const NewestBooksSuccess(this.books);
}
final class NewestBooksFailure extends NewestBooksState {
  final String errorMessage;
  const NewestBooksFailure(this.errorMessage);
}
