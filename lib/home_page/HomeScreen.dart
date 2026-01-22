import 'package:flutter/material.dart';
import 'package:islamy/feature/sebha/SebhaView.dart';

import '../../core/gen/assets.gen.dart';
import '../feature/Radio/RadioView.dart';
import '../feature/Timer/TimerView.dart';
import '../feature/hadith/HadithView.dart';
import '../feature/quran/OuranView.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    QuranView(),
    HadithView(),
    SebhaView(),
    RadioView(),
    TimerView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          currentIndex = index;
          setState(() {});
        },

        items: [
          BottomNavigationBarItem(
            label: 'quran',
            icon: Assets.icons.quranInActiveIcn.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Assets.icons.quranActiveIcn.svg(width: 25, height: 25),
            ),
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Assets.icons.hadithActiveIcn.svg(width: 25, height: 25),
            ),
            label: 'Hadith',
            icon: Assets.icons.hadithInActiveIcn.svg(width: 25, height: 25),
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Assets.icons.sebahaActiveIcn.svg(width: 25, height: 25),
            ),
            label: 'Sebha',
            icon: Assets.icons.sebhaInActiveIcn.svg(width: 25, height: 25),
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Assets.icons.radioActiveCin.svg(width: 25, height: 25),
            ),
            label: 'Radio',
            icon: Assets.icons.radioInActiveIcn.svg(width: 25, height: 25),
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.circular(44),
              ),
              child: Assets.icons.timeActiveIcn.svg(width: 25, height: 25),
            ),
            label: 'Timer',
            icon: Assets.icons.timeInActiveIcn.svg(width: 25, height: 25),
          ),
        ],
      ),
    );
  }
}
