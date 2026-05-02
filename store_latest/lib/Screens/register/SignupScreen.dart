import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/register/signup_controller.dart';
import 'package:store/Widgets/app_logo.dart';
import 'package:store/Screens/getx_bindings/signup_binding.dart';
import '../../constants.dart';

class SignupScreen extends StatelessWidget {
  SignupController controller = Get.find();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    bool Pas = true;
    bool cPas = true;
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
                  onChanged: (value) {
                    controller.userName = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'User Name is empty ! '.tr;
                    }
                  },
                  cursorColor: kMainColor,
                  decoration: InputDecoration(
                    hintText: 'User Name'.tr,
                    prefixIcon: Icon(
                      Icons.person,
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
                      return 'Please enter an email form !  (user@email.com)'.tr;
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
                child: Obx((){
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
                          controller.pasStatus.value ? Icons.visibility_off : Icons.visibility,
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
                })
              ),
            ),
            SizedBox(
              height: height * .02,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Obx((){
                  return TextFormField(
                    onChanged: (value) {
                      controller.confirmPassword = value;
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Confirm Password is empty !'.tr;
                      }
                      if (value.length < 8) {
                        return 'Please Enter at least 8 Characters'.tr;
                      }
                      if(value != controller.password){
                        return 'Not equal to the password ! '.tr;
                      }
                    },
                    obscureText: controller.confirmPasStatus.value,
                    cursorColor: kMainColor,
                    decoration: InputDecoration(
                      hintText: 'Confirm Password'.tr,
                      prefixIcon: Icon(
                        Icons.lock,
                        color: Color(0xFF646464),
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {
                         controller.changeconfirmPasStatus();
                        },
                        child: Icon(
                         controller.confirmPasStatus.value ? Icons.visibility_off : Icons.visibility,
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
                })
              ),
            ),
            SizedBox(
              height: height * .02,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: TextFormField(
                  onChanged: (value) {
                    controller.phoneNumber = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Phone Number is empty !'.tr;
                    }
                  },
                  cursorColor: kMainColor,
                  decoration: InputDecoration(
                    hintText: 'Phone Number'.tr,
                    prefixIcon: Icon(
                      Icons.add_call,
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

                     if(_globalKey.currentState!.validate()){

                     //do something
                    // //Navigator.pushNamed(context,LoginScreen.id);
                    // _register();
                       onClick();
                    }
                  },
                  child: Text(
                    'Sign up'.tr,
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
                  'Already have an account ? '.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed('/login');
                  },
                  child: Text(
                    'Login'.tr,
                    style: TextStyle(
                      color: Color(0xFFFF6B00),
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }

  void onClick() async {
    EasyLoading.show(
      status: 'Loading...',
      dismissOnTap: true,

    );

    await controller.registerOnClick();
    if (controller.signupStatus) {
      Get.offNamed('/login');
      EasyLoading.showSuccess(controller.message);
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
