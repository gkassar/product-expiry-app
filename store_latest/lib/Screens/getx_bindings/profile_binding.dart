import 'package:get/get.dart';
import 'package:store/Screens/profile/profile_controller.dart';

class ProfileBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<ProfileController>(ProfileController());
  }

}