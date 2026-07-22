import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/model/quran_resources.dart';
import 'package:islami_app/providers/most_recent_provider.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_content_widget.dart';
import 'package:islami_app/ui/home/tabs/quran/details/sura_item_widget.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_colors.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

class SuraDetailsScreen1 extends StatefulWidget {
  SuraDetailsScreen1({super.key});

  @override
  State<SuraDetailsScreen1> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen1> {
  String verses = '';
  late MostRecentProvider mostRecentProvider;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.03,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(AppAssets.decorationBg),
        ),
      ),
      child: Column(
        spacing: height * 0.04,
        children: [
          Text(
            QuranResources.arabicQuranSuraList[index],
            style: AppStyles.bold24Primary,
          ),
          Expanded(
            child: verses.isEmpty
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : SingleChildScrollView(
                    child: SuraContentWidget(content: verses),
                  ),
          ),
          SizedBox(height: height * 0.06),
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
      lines[i] += '[${i + 1}]';
    }
    verses = lines.join(' ');
    Future.delayed(Duration(seconds: 1), () => setState(() {}));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.readMostRecent();
  }
}

///import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:islami_app/model/quran_resources.dart';
// import 'package:islami_app/providers/most_recent_provider.dart';
// import 'package:islami_app/ui/home/tabs/quran/details/sura_content_widget.dart';
// import 'package:islami_app/ui/home/tabs/quran/details/sura_item_widget.dart';
// import 'package:islami_app/utils/app_assets.dart';
// import 'package:islami_app/utils/app_colors.dart';
// import 'package:islami_app/utils/app_styles.dart';
// import 'package:provider/provider.dart';
//
// class SuraDetailsScreen1 extends StatefulWidget {
//   SuraDetailsScreen1({super.key});
//
//   @override
//   State<SuraDetailsScreen1> createState() => _SuraDetailsScreenState();
// }
//
// class _SuraDetailsScreenState extends State<SuraDetailsScreen1> {
//   String verses = '';
//   late MostRecentProvider mostRecentProvider;
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     int index = ModalRoute.of(context)?.settings.arguments as int;
//      mostRecentProvider = Provider.of<MostRecentProvider>(context);
//     if(verses.isEmpty){
//       loadSuraFile(index);
//     }
//     return Scaffold(
//       backgroundColor: AppColors.blackColor,
//       appBar: AppBar(
//         backgroundColor: AppColors.blackColor,
//         iconTheme: IconThemeData(
//           color: AppColors.primaryColor,
//         ),
//         centerTitle: true,
//         title: Text(QuranResources.englishQuranSuraList[index],
//           style: AppStyles.bold20Primary,
//         ),
//       ),
//       body: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: width*0.04,
//           vertical: height*0.03,
//         ),
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             fit: BoxFit.fill,
//               image: AssetImage(AppAssets.decorationBg),
//           ),
//         ),
//         child: Column(
//           spacing: height*0.04,
//           children: [
//             Text(QuranResources.arabicQuranSuraList[index],
//               style: AppStyles.bold24Primary,
//             ),
//             Expanded(child: verses.isEmpty ?
//             Center(child: CircularProgressIndicator(
//               color: AppColors.primaryColor,
//             ))
//                 :
//             SingleChildScrollView(
//               child: SuraContentWidget(content: verses)
//             ),
//             ),
//             SizedBox(height: height*0.06),
//           ],
//         ),
//       ),
//     );
//   }
//
//   void loadSuraFile(int index) async{
//     String fileContent = await rootBundle.loadString('assets/files/quran/${index+1}.txt');
//     List<String> lines = fileContent.split('\n');
//     for(int i = 0; i < lines.length; i++){
//       lines[i] += '[${i+1}]';
//     }
//     verses = lines.join(' ');
//     Future.delayed(Duration(seconds: 1), () => setState(() {
//
//     }),);
//   }
//
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//     mostRecentProvider.readMostRecent();
//   }
// }
