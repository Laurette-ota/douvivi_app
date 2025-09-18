import 'package:flutter/material.dart';
import '../../important/app_colors.dart';
import '../../important/app_images.dart';
import '../on_boarding/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    // Navigate to onboarding after 5  seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingView()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              BasicsColors.white,
              Orange.degradeOrange    
            ],
            stops: [0.4, 1],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        
        child: Center(
          child: Image.asset(
            AppImages.logoOfficial,
            width: 200, 
            height: 200
          ),
        ),
      ),
    );
  }
}
