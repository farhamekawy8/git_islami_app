import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class RadioWidget extends StatelessWidget {
  const RadioWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: height * 0.05),
            child: Image.asset(AppAssets.radioContainerImage),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: height * 0.04,
            children: [
              Padding(
                padding: EdgeInsets.only(top: height * 0.02),
                child: Text(
                  'Radio Ibrahim Al-Akdar',
                  textAlign: TextAlign.center,
                  style: AppStyles.bold20Black,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(AppAssets.playIcon),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(AppAssets.soundIcon),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
