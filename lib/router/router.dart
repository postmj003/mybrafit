import 'package:go_router/go_router.dart';
import '../screens/splash/splash_page.dart';
import '../screens/home/home_page.dart';
import '../screens/diagnosis/diagnosis_page.dart';
import '../screens/result/result_page.dart';
import '../screens/recommendation/recommendation_page.dart';
import '../screens/product_detail/product_detail_page.dart';
import '../screens/favorites/favorites_page.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/diagnosis',
      builder: (context, state) => const DiagnosisPage(),
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) => const ResultPage(),
    ),
    GoRoute(
      path: '/recommendation',
      builder: (context, state) => const RecommendationPage(),
    ),
    GoRoute(
      path: '/product_detail',
      builder: (context, state) {
        final productId = state.extra as String;
        return ProductDetailPage(productId: productId);
      },
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
  ],
);
