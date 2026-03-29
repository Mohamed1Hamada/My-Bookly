import 'package:dio/dio.dart';
import 'package:folder/Features/Home/data/repos/home_repo.dart';
import 'package:folder/Features/Home/data/repos/home_repo_impl.dart';
import 'package:folder/Features/search/data/repo/search_repo.dart';
import 'package:folder/Features/search/data/repo/search_repo_impl.dart';
import 'package:folder/core/utlis/api_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupServiceLocator() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HomeRepo>(HomeRepoImpl(getIt.get<ApiService>()));
  getIt.registerSingleton<SearchRepo>(SearchRepoImpl(ApiService(Dio())));
}
