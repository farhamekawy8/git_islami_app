import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/ui/home/home_screen.dart';
import 'package:islami_app/ui/home/tabs/hadeth/details/hadeth_details_screen.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_details_screen.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_details_screen1.dart';
import 'package:islami_app/ui/onboarding/on_boarding_screen.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      initialRoute: AppRoutes.onBoardingRouteName,
      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(),
        AppRoutes.onBoardingRouteName: (context) => OnBoardingScreen(),
        AppRoutes.suraDetailsRouteName: (context) => SuraDetailsScreen(),
        AppRoutes.hadethDetailsRouteName: (context) => HadethDetailsScreen(),
        AppRoutes.suraDetailsRouteName1: (context) => SuraDetailsScreen1(),
      },
    );
  }
}
