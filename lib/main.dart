import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/Features/Home/data/repos/home_repo.dart';
import 'package:folder/Features/Home/data/repos/home_repo_impl.dart';
import 'package:folder/Features/Home/presentation/manager/Featured_books/featured_books_cubit.dart';
import 'package:folder/Features/Home/presentation/manager/Newset_books/newset_books_cubit.dart';
import 'package:folder/constants.dart';
import 'package:folder/core/utlis/app_router.dart';
import 'package:folder/core/utlis/service_locator.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setupServiceLocator();
  runApp(const Bookly());
}

class Bookly extends StatelessWidget {
  const Bookly({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NewsetBooksCubit(getIt.get<HomeRepo>())..fetchNewsetBooks(),
        ),
        BlocProvider(
          create: (context) =>
              FeaturedBooksCubit(getIt.get<HomeRepo>())
                ..fetchFeaturedBooks(),   // Fetch featured books when the cubit is created
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
        ),
      ),
    );
  }
}
