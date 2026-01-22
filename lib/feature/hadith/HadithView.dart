import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/core/gen/assets.gen.dart';
import 'package:islamy/feature/hadith/widgets/cardWidget.dart';
import 'package:islamy/models/hadith_data.dart';

class HadithView extends StatefulWidget {
  const HadithView({super.key});

  static const String routeName = '/hadith_View';

  @override
  State<HadithView> createState() => _HadithViewState();
}

class _HadithViewState extends State<HadithView> {
  @override
  Widget build(BuildContext context) {
    if (hadithList.isEmpty) _loadHaith();
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.hadithBackgroundImg.provider(),
          fit: BoxFit.fill,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Assets.images.headerLogoImg.image(),
          ),
          // SizedBox(height: 20),
          Expanded(
            child: CarouselSlider(
              items: hadithList
                  .map((e) => SliderWidget(hadithData: e))
                  .toList(),

              options: CarouselOptions(
                height: MediaQuery.of(context).size.height * 0.6,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<HadithData> hadithList = [];

  Future<void> _loadHaith() async {
    for (int i = 1; i <= 50; i++) {
      String hadith = await rootBundle.loadString('assets/Hadeeth/h$i.txt');

      int hadithLength = hadith.trim().indexOf('\n');

      String hadithTitle = hadith.substring(0, hadithLength);
      String hadithBody = hadith.substring(hadithLength + 1);

      HadithData hadithData = HadithData(
        hadithTitle: hadithTitle,
        hadithBody: hadithBody,
      );

      hadithList.add(hadithData);
    }

    setState(() {});
  }
}
