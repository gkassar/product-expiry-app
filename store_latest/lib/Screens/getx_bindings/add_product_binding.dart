import 'package:get/get.dart';
import 'package:store/Screens/add_product/addproducts_controller.dart';

class AddProductBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<AddProductController>(AddProductController());
  }

}