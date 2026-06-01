import 'package:go_router/go_router.dart';


import 'screens/login_screen.dart';
import 'screens/product_screen.dart';
import 'screens/result_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/',


  routes: [


    GoRoute(
      path: '/',
      builder: (context, state) => LoginScreen(),
    ),


    GoRoute(
      path: '/products',
      builder: (context, state) => ProductScreen(),
    ),


    GoRoute(
      path: '/result',
      builder: (context, state) => ResultScreen(),
    ),


  ],
);
