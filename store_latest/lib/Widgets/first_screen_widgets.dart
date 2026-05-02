import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/add_product/addProduct.dart';

import '../constants.dart';

class MainWidgets extends StatelessWidget {

String ScreenId;
String text;
MainWidgets({required this.ScreenId,required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: kOrange),
          borderRadius: BorderRadius.circular(20),
          color: kBorderColor,
        ),

        child: TextButton(

          onPressed: () {

            Navigator.pushNamed(context, ScreenId);


          },
          child: Text(
            text.tr,
            style: TextStyle(
fontFamily: 'Kalam',
              color: kGrey,
              fontSize: 35,
            ),
          ),
        ),
      ),
    );
  }
}
