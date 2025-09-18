import 'package:douvivi_app/important/app_colors.dart';
import 'package:douvivi_app/important/app_images.dart';
import 'package:flutter/material.dart';

class OnBoardingPage2 extends StatelessWidget {
  const OnBoardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
            children:[
              // Image
              Positioned(
                top: 50,
                right: 25,
                child:
                Image.asset(
                  AppImages.onBoardingImage2,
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
                          "Faites vous plaisir ",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: BasicsColors.black,
                          ),
                        ),
                        Text(
                            "Parcourez notre application et les milliers de"
                                " prestataires pour trouver ce que vous avez envie de manger aujourd'hui "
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
