import 'package:flutter/material.dart';
import '../../important/app_colors.dart';
import '../splash/splash_view.dart';
import 'on_boarding_page1/page1.dart';
import 'on_boarding_page2/page2.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // Background
          Container(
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
      ),

          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            children: const [
              OnBoardingPage1(),
              OnBoardingPage2(),
            ],
          ),

          // Navigation dots
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(2, (index) =>
                  Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: _currentPage == index ? 25 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color:
                        _currentPage == index
                            ? Orange.primarOrange
                            : Orange.secondOrange.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),

          // Skip button
          Positioned(
            top: 50,
            right: 20,
            child: TextButton(
              onPressed: () {
                // Navigate to main app or home
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SplashView()),
                );
              },
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: Orange.secondOrange,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
