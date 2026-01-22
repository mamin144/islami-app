// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// // import 'package:islami_project/images_intro_screen.dart';
// // import 'package:islami_project/quran/quran_screen.dart';
// // import 'package:islami_project/radio/radio_screen.dart';
//
// import 'package:islamy/core/gen/assets.gen.dart';
//
// class HomeScreen extends StatefulWidget {
//   static const String routeName = 'homeScrren';
//
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   int bottomNavigationBarIndex = 0;
//   List<Widget> screens =[
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Image.asset(
//           Assets.images.quranBackgroundImg.path,
//           height: double.infinity,
//           width: double.infinity,
//           fit: BoxFit.fill,
//         ),
//         Scaffold(
//             body:PageView(
//         children: [
//         Container(color: Colors.red),
//         Container(color: Colors.green),
//         Container(color: Colors.blue),
//         ],
//         )
// ,
//         bottomNavigationBar: BottomNavigationBar(
//             currentIndex: bottomNavigationBarIndex,
//             onTap: (index) {
//               bottomNavigationBarIndex = index;
//               setState(() {});
//             },
//             items: [
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset(
//                   // colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
//                   Assets.icons.quranInActiveIcn.path,
//                   width: 25,
//                   height: 25,
//                 ),
//                 activeIcon: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.transparent,
//                     borderRadius: BorderRadius.circular(66),
//                   ),
//                   child: Assets.icons.quranActiveIcn.svg(
//                     width: 25,
//                     height: 25,
//                   ),
//                 ),
//                 label: 'Quran',
//               ),
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset( colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
//                   Assets.icons.quranInActiveIcn.path,
//                   width: 25,
//                   height: 25,
//                 ),
//                 activeIcon: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//                   decoration: BoxDecoration(
//                     // color: AppColors.clearColor,
//                     borderRadius: BorderRadius.circular(66),
//                   ),
//                   child: Assets.icons.quranActiveIcn.svg(
//                     width: 25,
//                     height: 25,
//                   ),
//                 ),
//                 label: 'Quran',
//               ),
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset( colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
//                   Assets.icons.quranInActiveIcn.path,
//                   width: 25,
//                   height: 25,
//                 ),
//                 activeIcon: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//                   decoration: BoxDecoration(
//                     // color: AppColors.clearColor,
//                     borderRadius: BorderRadius.circular(66),
//                   ),
//                   child: Assets.icons.quranActiveIcn.svg(
//                     width: 25,
//                     height: 25,
//                   ),
//                 ),
//                 label: 'Quran',
//               ),
//               // BottomNavigationBarItem(
//               //   icon: SvgPicture.asset(
//               //     AppIcon.iconHadith,
//               //     width: 25,
//               //     height: 25,
//               //   ),
//               //   label: 'Hadith',
//               //   activeIcon: Container(
//               //     padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//               //     decoration: BoxDecoration(
//               //       color: AppColors.clearColor,
//               //       borderRadius: BorderRadius.circular(66),
//               //     ),
//               //     child: Assets.icons.iconActiveHadith.svg(
//               //       width: 25,
//               //       height: 25,
//               //     ),
//               //   ),
//               // ),
//               // BottomNavigationBarItem(
//               //   icon: SvgPicture.asset(
//               //     AppIcon.iconSebha,
//               //     width: 25,
//               //     height: 25,
//               //   ),
//               //   label: 'Sebha',
//               //   activeIcon: Container(
//               //     padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//               //     decoration: BoxDecoration(
//               //       color: AppColors.clearColor,
//               //       borderRadius: BorderRadius.circular(66),
//               //     ),
//               //     child: Assets.icons.iconSebhaActive.svg(
//               //       width: 25,
//               //       height: 25,
//               //     ),
//               //   ),
//               // ),
//               // BottomNavigationBarItem(
//               //   icon: SvgPicture.asset(
//               //     AppIcon.iconRadio,
//               //     width: 25,
//               //     height: 25,
//               //   ),
//               //   label: 'Radio',
//               //   activeIcon: Container(
//               //     padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//               //     decoration: BoxDecoration(
//               //       color: AppColors.clearColor,
//               //       borderRadius: BorderRadius.circular(66),
//               //     ),
//               //     child: Assets.icons.iconRadioActive.svg(
//               //       width: 25,
//               //       height: 25,
//               //     ),
//               //   ),
//               // ),
//               // BottomNavigationBarItem(
//               //   icon: Assets.icons.quranInActiveIcn.svg(width: 25,height: 25),
//               //   label: 'Time',
//               //   activeIcon: Container(
//               //     padding: EdgeInsets.symmetric(horizontal: 18, vertical: 6),
//               //     decoration: BoxDecoration(
//               //       color: AppColors.clearColor,
//               //       borderRadius: BorderRadius.circular(66),
//               //     ),
//               //     child: Assets.icons.iconActiveTime.svg(width: 25, height: 25),
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
