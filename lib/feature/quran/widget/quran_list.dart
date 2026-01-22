import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islamy/models/sura_data.dart';

import '../../../Colors/AppColors.dart';
import '../../../core/extenstion/padding_extension.dart';
import '../../../core/gen/assets.gen.dart';

class quranList extends StatelessWidget {
  const quranList({super.key, required this.suraData, required this.onTap});

  final SuraData suraData;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        onTap();
      },
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.icons.suraNumberIcn.provider(),
              ),
            ),
            child: Text(
              suraData.suraNumber,
              style: TextStyle(
                fontSize: 20,
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                suraData.suraNameEN,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: AppColors.white,
                ),
              ),
              Text(
                '${suraData.Versess} Verses',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          Spacer(),
          Text(
            suraData.suraNameAR,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: AppColors.white,
            ),
          ),
        ],
      ).setHorizontalPaddingOnWidget(20),
    );
  }
}
