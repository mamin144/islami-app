import 'package:flutter/material.dart';
import 'package:islamy/home_page/HomeScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = '/splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  //RouteName
  @override
  void initState() {
    super.initState();

    // TODO: implement initState
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            'assets/images/splash_background_img.png',
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}
