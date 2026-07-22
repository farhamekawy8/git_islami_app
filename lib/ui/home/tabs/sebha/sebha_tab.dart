import 'dart:math';
import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_assets.dart';
import 'package:islami_app/utils/app_styles.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double rotationAngle = 0;

  String zekr = 'سبحان الله';

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى ', style: AppStyles.bold36White),
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: height * 0.06),
              child: InkWell(
                onTap: () {
                  setState(() {
                    counter++;
                    rotationAngle = -(counter * 2 * pi) / 33;
                    print(counter);

                    if (counter == 34) {
                      if (zekr == 'سبحان الله') {
                        zekr = 'الحمد لله';
                      } else if (zekr == 'الحمد لله') {
                        zekr = 'الله أكبر';
                      } else if (zekr == 'الله أكبر') {
                        zekr = 'لا إله إلا الله';
                      } else if (zekr == 'لا إله إلا الله') {
                        zekr = 'سبحان الله';
                      }
                      counter = 0;
                    }
                  });
                },
                child: Transform.rotate(
                  angle: rotationAngle,
                  child: Image.asset(AppAssets.sebhaBody),
                ),
              ),
            ),
            Positioned(child: Image.asset(AppAssets.sebhaHeader)),

            Positioned.fill(
              top: height * 0.05,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: height * 0.02,
                  children: [
                    Text('$zekr', style: AppStyles.bold36White),
                    Text('$counter', style: AppStyles.bold36White),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
