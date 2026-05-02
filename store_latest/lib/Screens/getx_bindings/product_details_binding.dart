import 'package:get/get.dart';
import 'package:store/Screens/product_details/product_details_controller.dart';

class ProductDetailsBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<ProductDetailsController>(ProductDetailsController());
  }

}