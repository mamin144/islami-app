import 'package:flutter/material.dart';
import 'package:islamy/Colors/AppColors.dart';
import 'package:islamy/core/gen/assets.gen.dart';
import 'package:islamy/models/hadith_data.dart';

class SliderWidget extends StatelessWidget {
  final HadithData hadithData;

  const SliderWidget({super.key, required this.hadithData});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: AlignmentGeometry.bottomCenter,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.gold,
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Assets.images.imgLeftCorner.image(
                      color: AppColors.black,
                      width: 92,
                    ),
                    Assets.images.imgRightCorner.image(
                      color: AppColors.black,
                      width: 92,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Assets.images.hadithCardBackGround1.image(
                  fit: BoxFit.cover,
                ),
              ),

              Assets.images.imgBottomDecoration.image(
                color: AppColors.black,
                fit: BoxFit.cover,
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30),
              Text(
                hadithData.hadithTitle,
                style: TextStyle(
                  fontSize: 26,
                  fontFamily: 'janna',
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: ListView.separated(
                    physics: ClampingScrollPhysics(),
                    // scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(vertical: 10),
                    itemBuilder: (context, index) => Text(
                      hadithData.hadithBody,
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'janna',
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    separatorBuilder: (context, index) => SizedBox(height: 10),
                    itemCount: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
