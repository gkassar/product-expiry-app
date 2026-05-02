import 'package:get/get.dart';
import 'package:store/Screens/edit_product/edit_product_controller.dart';

class EditProductBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<EditProductController>(EditProductController());
  }

}