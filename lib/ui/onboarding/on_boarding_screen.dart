import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class OnBoardingScreen extends StatefulWidget {
  OnBoardingScreen({super.key});

  @override
  OnBoardingScreenState createState() => OnBoardingScreenState();
}

class OnBoardingScreenState extends State<OnBoardingScreen> {
  final introKey = GlobalKey<OnBoardingScreenState>();

  void _onIntroEnd(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.homeRouteName);
  }

  @override
  Widget build(BuildContext context) {
    final pageDecoration = PageDecoration(
      titleTextStyle: AppStyles.bold24Primary,
      bodyTextStyle: AppStyles.bold16Primary,
      bodyPadding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
      pageColor: AppColors.blackColor,
      imagePadding: EdgeInsets.only(top: 200.0),
      titlePadding: const EdgeInsets.all(40),
      imageFlex: 0,
      bodyFlex: 0,
      imageAlignment: Alignment.center,
      bodyAlignment: Alignment.center,
    );
    return Scaffold(
      body: IntroductionScreen(
        key: introKey,
        globalBackgroundColor: AppColors.blackColor,
        allowImplicitScrolling: true,
        globalHeader: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: 15),
            child: Image.asset(AppAssets.logo, width: 250, fit: BoxFit.fill),
          ),
        ),

        pages: [
          PageViewModel(
            title: "Welcome To Islami App",
            body: "",
            image: Image.asset(
              AppAssets.firstIntroduction,
              fit: BoxFit.contain,
            ),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Welcome To Islami",
            body: "We Are Very Excited To Have You In Our Community",
            image: Image.asset(
              AppAssets.secondIntroduction,
              fit: BoxFit.contain,
            ),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Reading the Quran",
            body: "Read, and your Lord is the Most Generous",
            image: Image.asset(
              AppAssets.thirdIntroduction,
              fit: BoxFit.contain,
            ),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Bearish",
            body: "Praise the name of your Lord, the Most High",
            image: Image.asset(
              AppAssets.fourthIntroduction,
              fit: BoxFit.contain,
            ),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Holy Quran Radio",
            body:
                "You can listen to the Holy Quran Radio through the application for free and easily",
            image: Image.asset(
              AppAssets.fifthIntroduction,
              fit: BoxFit.contain,
            ),
            decoration: pageDecoration,
          ),
        ],

        onDone: () => _onIntroEnd(context),
        onSkip: () => _onIntroEnd(context),

        showNextButton: true,
        showBackButton: true,

        back: Text(
          'Back',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        skip: Text(
          'Skip',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        next: Text(
          'Next',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        done: Text(
          'Finish',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),

        curve: Curves.fastLinearToSlowEaseIn,
        controlsMargin: EdgeInsets.all(16),

        dotsDecorator: DotsDecorator(
          size: Size(8.0, 8.0),
          color: Colors.grey,
          activeColor: AppColors.primaryColor,
          activeSize: Size(18.0, 8.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        ),
      ),
    );
  }
}
