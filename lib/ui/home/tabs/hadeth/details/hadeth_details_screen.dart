import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/hadeth_details_args.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class HadethDetailsScreen extends StatelessWidget {
  HadethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var args = ModalRoute.of(context)?.settings.arguments as HadethDetailsArgs;

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        centerTitle: true,
        title: Text('Hadeth ${args.index}', style: AppStyles.bold20Primary),
      ),
      body: Column(
        spacing: height * 0.02,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.leftCornerImage),
                Expanded(
                  child: HadethTextWidget(
                    text: args.hadeth?.title ?? '',
                    textStyle: AppStyles.bold24Primary,
                  ),
                ),
                Image.asset(AppAssets.rightCornerImage),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                child: HadethTextWidget(
                  text: args.hadeth?.content ?? '',
                  textStyle: AppStyles.bold20Primary,
                ),
              ),
            ),
          ),
          Image.asset(AppAssets.masjedImage),
        ],
      ),
    );
  }
}
