import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/hadeth.dart';
import 'package:islami_app/model/hadeth_details_args.dart';
import 'package:islami_app/ui/home/tabs/hadeth/hadeth_text_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_routes.dart';
import 'package:islami_app/utils/app_styles.dart';

class HadethItem extends StatefulWidget {
  final int index;

  HadethItem({super.key, required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  Hadeth? hadeth;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadethFile();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () {
        // todo: navigate to hadeth details screen
        Navigator.of(context).pushNamed(
          AppRoutes.hadethDetailsRouteName,
          arguments: HadethDetailsArgs(hadeth: hadeth, index: widget.index),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: height * 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppColors.primaryColor,
        ),
        child: hadeth == null
            ? Center(
                child: CircularProgressIndicator(color: AppColors.blackBgColor),
              )
            : Column(
                spacing: height * 0.02,
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02,
                          vertical: height * 0.01,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(AppAssets.hadethLeftCorner),

                            Image.asset(AppAssets.hadethRightCorner),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: height * 0.06),
                          HadethTextWidget(
                            text: hadeth?.title ?? '',
                            textStyle: AppStyles.bold24Black,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Image.asset(
                          AppAssets.hadethBackground,
                          alignment: AlignmentGeometry.center,
                          height: 400,
                          width: 400,
                          fit: BoxFit.cover,
                        ),
                        HadethTextWidget(
                          text: hadeth?.content ?? '',
                          textStyle: AppStyles.bold16Black,
                        ),
                      ],
                    ),
                  ),
                  Image.asset(AppAssets.hadethMasjed),
                ],
              ),
      ),
    );
  }

  void loadHadethFile() async {
    String hadethContent = await rootBundle.loadString(
      'assets/files/hadeth/h${widget.index}.txt',
    );
    int hadethFileIndex = hadethContent.indexOf('\n');
    String title = hadethContent.substring(0, hadethFileIndex);
    String content = hadethContent.substring(hadethFileIndex + 1);
    hadeth = Hadeth(title: title, content: content);
    Future.delayed(Duration(seconds: 1), () => setState(() {}));
  }
}
