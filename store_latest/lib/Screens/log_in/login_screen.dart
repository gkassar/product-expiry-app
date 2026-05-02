import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:store/Screens/log_in/login_controller.dart';
import 'package:store/Widgets/app_logo.dart';
import 'package:store/Widgets/custom_check_box.dart';

import '../../constants.dart';

class LoginScreen extends StatelessWidget {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  LoginController controller = Get.find();


  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;


    return Scaffold(
      backgroundColor: kMainColor,
      body: Form(
        key: _globalKey,
        child: ListView(
          children: [
            the_app_logo(),
            SizedBox(
              height: height * .1,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: TextFormField(
                  keyboardType: TextInputType.emailAddress,

                  onChanged: (value) {
                    controller.email = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Email is empty ! '.tr;
                    }
                    if(value.isEmail){

                    }else {
                      return 'Please enter email !  (user@email.com)'.tr;
                    }
                  },
                  cursorColor: kMainColor,
                  decoration: InputDecoration(
                    hintText: 'Email'.tr,
                    prefixIcon: Icon(
                      Icons.email,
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
                ),
              ),
            ),
            SizedBox(
              height: height * .02,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Obx(() {
                    return TextFormField(
                      onChanged: (value) {
                        controller.password = value;
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Password is empty !'.tr;
                        }
                        if (value.length < 8) {
                          return 'Please Enter at least 8 Characters'.tr;
                        }

                      },
                      obscureText: controller.pasStatus.value,
                      cursorColor: kMainColor,
                      decoration: InputDecoration(
                        hintText: 'Password'.tr,
                        prefixIcon: Icon(
                          Icons.lock,
                          color: Color(0xFF646464),
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () {
                            controller.changepasStatus();
                          },
                          child: Icon(
                            controller.pasStatus.value
                                ? Icons.visibility_off
                                : Icons.visibility,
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
                    );
                  })),
            ),
            SizedBox(
              height: 30,
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 125),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.center,
                  //crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Obx((){
                     return  CustomCheckbox(
                        onTap: () {
                          controller.changeCheckBoxStatus();

                        },
                        size: 25,
                        iconSize: 20,
                        isSelected: controller.checkBoxStatus.value,
                      );
                    },),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Keep Me Sign In'.tr,
                      style: TextStyle(
                        color: kBorderColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: height * .05,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 125),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFFF6B00),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: TextButton(
                  onPressed: () {
                    if (_globalKey.currentState!.validate()) {
                    //do something
                    //Navigator.pushNamed(context, Home.id);


                    onClickLogin();}
                  },
                  child: Text(
                    'Login'.tr,
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: height * .05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'New User ? '.tr,
                  style: TextStyle(
                    color: Color(0xFF646464),
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/signup');
                  },
                  child: Text(
                    'Sign up'.tr,
                    style: TextStyle(
                      color: Color(0xFFFF6B00),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),

            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {

                      controller.selectedLang = 'ar';

                      controller.changeSelectedLang();
                      Get.updateLocale(Locale(controller.selectedLang));
                    },
                    child: Obx((){
                      return Text(
                        'العربية',
                        style: TextStyle(
                          color: controller.selectedLangBool.value ? kGrey:kOrange,
                        ),
                      );
                    })
                  ),
                  TextButton(
                    onPressed: () {

                      controller.selectedLang = 'en';

                      controller.changeSelectedLang();

                      Get.updateLocale(Locale(controller.selectedLang));
                    },
                    child: Obx((){
                      return Text(
                        'English',
                        style: TextStyle(
                          color: controller.selectedLangBool.value ? kOrange:kGrey,
                        ),
                      );
                    })
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onClickLogin() async {
    EasyLoading.show(
      status: 'Loading...',
    );

    await controller.loginOnClick();
    if (controller.loginStatus) {
      Get.offNamed('/login');
      EasyLoading.showSuccess(controller.message);
      Get.offAllNamed('/home');
    } else {
      EasyLoading.showError(
        controller.message,
        duration: Duration(seconds: 10),
        dismissOnTap: true,
      );

      print('error here');
    }
  }
}
