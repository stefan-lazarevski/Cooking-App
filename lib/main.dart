// import 'package:flutter/material.dart';
// import 'screens/categories.dart';
// import 'screens/category_meals.dart';
// import 'screens/meal_details.dart';
//
// void main() => runApp(MealApp());
//
// class MealApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Meals App',
//       theme: ThemeData(
//         primarySwatch: Colors.teal,
//         primaryColor: Color(0xFF2D9F8A),
//         scaffoldBackgroundColor: Color(0xFFF5F9F7),
//
//         appBarTheme: AppBarTheme(
//           backgroundColor: Color(0xFF2D9F8A),
//           foregroundColor: Colors.white,
//           elevation: 2,
//           centerTitle: false,
//         ),
//
//         cardTheme: CardThemeData(
//           elevation: 2,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//
//         colorScheme: ColorScheme.light(
//           primary: Color(0xFF2D9F8A),
//           secondary: Color(0xFF68C9B4),
//           surface: Colors.white,
//         ),
//       ),
//       initialRoute: '/',
//       routes: {
//         '/': (ctx) => CategoriesScreen(),
//         CategoryMealsScreen.routeName: (ctx) => CategoryMealsScreen(),
//         MealDetailsScreen.routeName: (ctx) => MealDetailsScreen(),
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/categories.dart';
import 'screens/category_meals.dart';
import 'screens/meal_details.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MealApp());
}

class MealApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        primaryColor: Color(0xFF2D9F8A),
        scaffoldBackgroundColor: Color(0xFFF5F9F7),

        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF2D9F8A),
          foregroundColor: Colors.white,
          elevation: 2,
          centerTitle: false,
        ),

        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        colorScheme: ColorScheme.light(
          primary: Color(0xFF2D9F8A),
          secondary: Color(0xFF68C9B4),
          surface: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => CategoriesScreen(),
        CategoryMealsScreen.routeName: (ctx) => CategoryMealsScreen(),
        MealDetailsScreen.routeName: (ctx) => MealDetailsScreen(),
      },
    );
  }
}