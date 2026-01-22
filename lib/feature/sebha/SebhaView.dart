import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/Colors/AppColors.dart';
import 'package:islamy/core/extenstion/padding_extension.dart';
import 'package:islamy/core/gen/assets.gen.dart';
import 'package:islamy/models/azkar_data.dart';

class SebhaView extends StatefulWidget {
  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  List<AzkarData> azkarList = [];
  int currentIndex = 0;
  int counter = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final String data = await rootBundle.loadString("assets/azkar.json");
    final Map<String, dynamic> decoded = json.decode(data);
    final List outerList = decoded['تسابيح'];

    final List innerList = outerList.first is List
        ? outerList.first
        : outerList;

    azkarList = innerList.map((e) => AzkarData.fromJson(e)).toList();

    counter = 0;
    currentIndex = 0;

    setState(() {});
  }

  void onSebhaClick() {
    counter++;

    if (counter >= azkarList[0].count) {
      counter = 0;
      currentIndex = (currentIndex + 1) % azkarList.length;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (azkarList.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    final azkar = azkarList[currentIndex];

    return Stack(
      children: [
        // الخلفية العامة للتطبيق
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.sbehaBackgroundImg.provider(),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Assets.images.headerLogoImg.image(),
            ),
            Text(
              azkar.category,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'janna',
                fontWeight: FontWeight.w700,
                fontSize: 25,
                color: AppColors.white,
              ),
            ).setHorizontalPaddingOnWidget(20),
            SizedBox(height: 10),
            // السبحة نفسها مع النص والعداد داخل الصورة
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: GestureDetector(
                  onTap: onSebhaClick,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      // استخدام أصغر بُعد لضمان الشكل المربع
                      final size = constraints.maxWidth < constraints.maxHeight
                          ? constraints.maxWidth
                          : constraints.maxHeight;

                      return Center(
                        child: Container(
                          width: size,
                          height: size,
                          child: Stack(
                            children: [
                              // صورة السبحة كخلفية
                              Image(
                                image: Assets.images.sebhaBody.provider(),
                                fit: BoxFit.contain,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                              // النص والعداد في المنتصف
                              Positioned.fill(
                                child: Padding(
                                  padding: EdgeInsets.all(size * 0.2),
                                  // 20% من حجم الصورة كـ padding
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // النص
                                      Expanded(
                                        child: Center(
                                          child: SingleChildScrollView(
                                            child: Text(
                                              azkar.content,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontFamily: 'janna',
                                                fontWeight: FontWeight.w700,
                                                fontSize: size * 0.055,
                                                // حجم الخط نسبي
                                                color: AppColors.white,
                                                height: 1.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      // العداد
                                      Text(
                                        counter.toString(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'janna',
                                          fontWeight: FontWeight.w700,
                                          fontSize: size * 0.07,
                                          // حجم الخط نسبي
                                          color: AppColors.white,
                                        ),
                                        textDirection: TextDirection.rtl,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
