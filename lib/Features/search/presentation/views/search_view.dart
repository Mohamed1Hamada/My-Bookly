import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/Features/search/data/repo/search_repo.dart';
import 'package:folder/Features/search/presentation/manager/Search_Result/search_result_cubit.dart';
import 'package:folder/Features/search/presentation/views/widgets/search_view_body.dart';
import 'package:folder/core/utlis/service_locator.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (context) => SearchResultCubit(getIt.get<SearchRepo>()),
          child: SearchViewBody(),
        ),
      ),
    );
  }
}
