import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class AzkarWidget extends StatelessWidget {
  AzkarWidget({super.key, required this.azkar, required this.image});

  String azkar;
  String image;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryColor),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        child: Column(
          children: [
            Image.asset(image),
            Text(azkar, style: AppStyles.bold20White),
          ],
        ),
      ),
    );
  }
}
