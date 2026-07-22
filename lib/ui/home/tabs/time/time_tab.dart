import 'package:flutter/material.dart';
import 'package:islami_app/ui/home/tabs/time/azkar_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        spacing: height * 0.02,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.brownColor,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Image.asset(AppAssets.prayers_time),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Azkar', style: AppStyles.bold16White),
          ),
          Row(
            spacing: width * 0.04,
            children: [
              AzkarWidget(
                azkar: 'Evening Azkar',
                image: AppAssets.leftAzkarImage,
              ),
              AzkarWidget(
                azkar: 'Morning Azkar',
                image: AppAssets.rightAzkarImage,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
