import 'package:douvivi_app/important/app_colors.dart';
import 'package:douvivi_app/important/app_images.dart';
import 'package:flutter/material.dart';

class OnBoardingPage1 extends StatelessWidget {
  const OnBoardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Stack(
        children:[
          // Image
          Positioned.fill(
            top: 50,
            right: 25,
            child: Image.asset(
              AppImages.onBoardingImage1,
              width: 300,
              height: 300,
            ),
        ),

          //Container
          Positioned(
            top: 400,
            right: 25,
            bottom: 100,
            left: 25,
            child:
            Container(
              decoration: BoxDecoration(
                color: BasicsColors.white,
                border: Border.all(
                  color: Orange.secondOrange,
                  width: 2.5,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    "Ca y est !",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: BasicsColors.black,
                    ),
                  ),
                  Text(
                      "Vous etes restaurateur ou particulier "
                      "Commencez des a présent a vous démarquer et vendre plus sur notre application",
                  ),
                ],
              ),
            )
        ),
          
        ]
      )
    );
  }
}
