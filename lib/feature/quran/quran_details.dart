import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/Colors/AppColors.dart';
import 'package:islamy/core/gen/assets.gen.dart';
import 'package:islamy/models/sura_data.dart';

class QuranDetails extends StatefulWidget {
  const QuranDetails({super.key});

  static const String routeName = '/quran_details';

  @override
  State<QuranDetails> createState() => _QuranDetailsState();
}

class _QuranDetailsState extends State<QuranDetails> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SuraData suraData = ModalRoute.of(context)!.settings.arguments as SuraData;
    if (verses.isEmpty) getQuran(suraData.suraNumber.toString());
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: AppColors.white),
        title: Text(
          suraData.suraNameEN,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.gold,
            fontSize: 24,
          ),
        ),
      ),
      body: SizedBox(
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            Assets.images.imgBottomDecoration.image(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Assets.images.imgLeftCorner.image(width: 92),
                      Text(
                        suraData.suraNameAR,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.gold,
                          fontSize: 24,
                        ),
                      ),
                      Assets.images.imgRightCorner.image(width: 92),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) => Text(
                        textAlign: TextAlign.center,
                        '${verses[index]}[${index + 1}]',
                        style: TextStyle(
                          fontFamily: 'janna',
                          fontWeight: FontWeight.w700,
                          color: AppColors.gold,
                          fontSize: 20,
                        ),
                        textDirection: TextDirection.rtl,
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 10),
                      itemCount: verses.length,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> verses = [];
  String allverses = '';

  Future<void> getQuran(String suraNumber) async {
    String quran = await rootBundle.loadString('assets/files/$suraNumber.txt');
    verses = quran.split('\n');
    allverses = verses.join();
    print(verses);
    setState(() {});
  }
}
