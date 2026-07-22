import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_details_screen1.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];

  bool isShowContent = false;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        iconTheme: IconThemeData(color: AppColors.primaryColor),
        centerTitle: true,
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold20Primary,
        ),

        actions: [
          IconButton(
            onPressed: () {
              isShowContent = !isShowContent;
              setState(() {});
            },
            icon: Icon(
              isShowContent ? Icons.double_arrow : Icons.double_arrow,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
      body: isShowContent
          ? SuraDetailsScreen1()
          : Column(
              spacing: height * 0.02,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(AppAssets.leftCornerImage),
                      Text(
                        QuranResources.arabicQuranSuraList[index],
                        style: AppStyles.bold24Primary,
                      ),
                      Image.asset(AppAssets.rightCornerImage),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                    child: verses.isEmpty
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          )
                        : ListView.separated(
                            itemBuilder: (context, index) {
                              return SuraItemWidget(
                                content: verses[index],
                                index: index,
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(height: height * 0.02);
                            },
                            itemCount: verses.length,
                          ),
                  ),
                ),
                Image.asset(AppAssets.masjedImage),
              ],
            ),
    );
  }

  void loadSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/quran/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    for (int i = 0; i < lines.length; i++) {
      print(lines[i]);
    }
    verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
