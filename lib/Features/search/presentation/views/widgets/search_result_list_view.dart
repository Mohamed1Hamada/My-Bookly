import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/Features/search/presentation/manager/Search_Result/search_result_cubit.dart';
import 'package:folder/core/widgets/custom_error_widget.dart';
import 'package:folder/core/widgets/custom_loading_indicator.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchResultCubit, SearchResultState>(
      builder: (context, state) {
        if (state is SearchResultSuccess) {
          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                // child: const BOOKListViewItem(),
                child: Text(state.books[index].volumeInfo.title ?? ''),
              );
            },
          );
        } else if (state is SearchResultFailure) {
          return CustomErrorWidget(state.errorMessage);
        } else if (state is SearchResultLoading) {
          return CustomLoadingIndicator();
        } else {
          return Center(child: Text('Search for a book to see results'));
        }
      },
    );
  }
}
