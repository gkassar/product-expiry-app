import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:store/constants.dart';

import 'package:get/get.dart';

class NumberTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  String _errorMessage(String str)
  {
    switch(hint){


      case 'Password' : return 'Password is empty !';
      case 'Confirm Password' : return 'Confirm Password is empty !';
      case 'Phone Number' : return 'Phone Number is empty !'.tr;
    }return '';
  }
  NumberTextField({required this.hint,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(

      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: TextFormField(
          validator: (value){
            if(value!.isEmpty){
              return _errorMessage(hint);
            }



          },
          obscureText: hint=='Password'||hint=='Confirm Password'? true:false,
          cursorColor: kMainColor,
          decoration: InputDecoration(
            hintText: hint.tr,
            prefixIcon: Icon(

              icon,
              color: Color(0xFF646464),
            ),
            filled: true,
            fillColor: kBorderColor,

            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide(
                  color: Color(0xFFFF6B00),
                )),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(

                  color: Color(0xFFFF6B00),
                )),
            border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0xFFFF6B00),
                )),
          ),
          keyboardType: TextInputType.number,
        ),
      ),
    );
  }
}

