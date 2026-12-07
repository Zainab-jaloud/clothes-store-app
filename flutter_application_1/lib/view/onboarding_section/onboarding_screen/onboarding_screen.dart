import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/onboarding_section/onboarding_screen/page_one_onboarding.dart';
import 'package:flutter_application_1/view/onboarding_section/onboarding_screen/page_two_onboarding.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController controller = PageController();
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:PageView(
         controller: controller,
        children: [
          OnBoardingOne(controller: controller),
          OnBoardingTwo() ,
      ],
      ),
   
    );
  }
}
