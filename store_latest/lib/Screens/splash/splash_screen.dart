import 'package:flutter/material.dart';
import 'package:store/Widgets/app_logo.dart';
import 'package:store/constants.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: SafeArea(

  child: Container(
    height: MediaQuery.of(context).size.height,
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: kMainColor,

    ),
    child:Column(
      children: [
        SizedBox(height: 100,),
        Image(image: AssetImage('images/icons/logo_dark.png'),),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 100),
          child: Row(
            children: [

              Text(
                'ShopL',
                style: TextStyle(
                  color: Color(0xFF7E7E7E),

                  fontSize: 35,
                ),
              ),
              Text(
                'y',
                style: TextStyle(
                  color: Color(0xFFFF9A50),

                  fontSize: 35,
                ),
              ),
              Text(
                'fter',
                style: TextStyle(
                  color: Color(0xFF7E7E7E),

                  fontSize: 35,
                ),
              ),

            ],
          ),
        ),
      ],
    ),
  ),
),


    );
  }
}
