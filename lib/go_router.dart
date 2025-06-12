import 'package:news_app_flutter/pages/detailed_page.dart';
import 'package:news_app_flutter/pages/home_page.dart';
import 'package:news_app_flutter/pages/sign_up_page.dart';
import 'common/all_imports.dart';

final GoRouter goRouter = GoRouter(
  routes: [
    GoRoute(
      path: MyHomePage.pageName,
      builder: (context, state) => MyHomePage(title: 'News App'),
    ),
    GoRoute(path: HomePage.pageName, builder: (context, state) => HomePage()),
    GoRoute(
      path: DetailedPage.pageName,
      builder: (context, state) {
        var article = state.extra as Article;
        return DetailedPage(article: article);
      },
    ),
    GoRoute(
      path: SignUpPage.pageName,
      builder: (context, state) {
        return SignUpPage();
      },
    ),
  ],
);
