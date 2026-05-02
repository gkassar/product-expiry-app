import 'package:get/get.dart';
import 'package:store/Screens/register/signup_controller.dart';


class SignupBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<SignupController>(SignupController());
  }

}