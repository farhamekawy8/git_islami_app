import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/cache/shared_preference_utils.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/ui/home/tabs/quran/most_recent_widget.dart';
import 'package:islami_app/ui/home/tabs/quran/sura_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(
    114,
    (index) => index, // 114
  );

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            TextField(
              style: TextStyle(color: AppColors.whiteColor),
              cursorColor: AppColors.primaryColor,
              onChanged: (text) {
                searchBySuraName(text);
              },
              decoration: InputDecoration(
                enabledBorder: builtTextFieldDecoration(),
                focusedBorder: builtTextFieldDecoration(),
                prefixIcon: SvgPicture.asset(AppAssets.iconSearch),
                hintText: 'Sura Name',
                hintStyle: AppStyles.bold16White,
              ),
            ),
            MostRecentWidget(),
            Text('Suras List', style: AppStyles.bold16White),
            filterList.isEmpty
                ? Center(
                    child: Text(
                      'No Sura Name found',
                      style: AppStyles.bold20Primary,
                    ),
                  )
                : ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          // todo: save suraIndex
                          saveLastSuraIndex(filterList[index]);
                          Navigator.of(context).pushNamed(
                            AppRoutes.suraDetailsRouteName,
                            arguments: filterList[index],
                          );
                        },
                        child: SuraWidget(index: filterList[index]),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Divider(
                        color: AppColors.whiteColor,
                        thickness: 2,
                        indent: width * 0.06,
                        endIndent: width * 0.06,
                        height: height * 0.02,
                      );
                    },
                    itemCount: filterList.length,
                  ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder builtTextFieldDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
    );
  }

  void searchBySuraName(String suraName) {
    List<int> searchResultList = [];
    for (int i = 0; i < QuranResources.englishQuranSuraList.length; i++) {
      if (QuranResources.englishQuranSuraList[i].toLowerCase().contains(
        suraName.toLowerCase(),
      )) {
        searchResultList.add(i);
      }
      if (QuranResources.arabicQuranSuraList[i].contains(suraName)) {
        searchResultList.add(i);
      }
    }
    filterList = searchResultList;
    setState(() {});
  }
}
