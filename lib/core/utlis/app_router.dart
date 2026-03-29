import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/Features/Home/data/models/book_model/book_model.dart';
import 'package:folder/Features/Home/data/repos/home_repo.dart';
import 'package:folder/Features/Home/presentation/manager/similar_books/similar_books_cubit.dart';
import 'package:folder/Features/Home/presentation/view/book_details_view.dart';
import 'package:folder/Features/Home/presentation/view/home_view.dart';
import 'package:folder/Features/Splash/presentation/views/splash_view.dart';
import 'package:folder/Features/search/data/repo/search_repo.dart';
import 'package:folder/Features/search/presentation/manager/Search_Result/search_result_cubit.dart';
import 'package:folder/Features/search/presentation/views/search_view.dart';
import 'package:folder/core/utlis/service_locator.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const String kHomeView = '/homeView';
  static const String kBookDetailsView = '/bookDetailsView';
  static const String kSearchView = '/searchView';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(path: kHomeView, builder: (context, state) => const HomeView()),

      GoRoute(
        path: kSearchView,
        builder: (context, state) => BlocProvider(
          create: (context) => SearchResultCubit(getIt.get<SearchRepo>()),
          child: const SearchView(),
        ),
      ),
      GoRoute(
        path: kBookDetailsView,
        builder: (context, state) => BlocProvider(
          create: (context) => SimilarBooksCubit(getIt.get<HomeRepo>()),
          child: BookDetailsView(bookModel: state.extra as BookModel),
        ),
      ),
    ],
  );
}
