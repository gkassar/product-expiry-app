import 'package:flutter/material.dart';
import 'package:store/constants.dart';

import 'package:get/get.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({Key? key}) : super(key: key);

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool Pas = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: TextFormField(
          validator: (value) {
            if (value!.isEmpty) {
              return 'Password is empty !'.tr;
            }
            if (value.length < 8) {
              return 'Please Enter at least 8 Characters'.tr;
            }
          },
          obscureText: Pas,
          cursorColor: kMainColor,
          decoration: InputDecoration(
            hintText: 'Password'.tr,
            prefixIcon: Icon(
              Icons.lock,
              color: Color(0xFF646464),
            ),
            suffixIcon: GestureDetector(
              onTap: (){
                setState(() {
                  Pas =!Pas;
                });
              },
              child: Icon(
                Pas ?Icons.visibility:Icons.visibility_off,
                color: Color(0xFF646464),
              ),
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
        ),
      ),
    );
  }
}
