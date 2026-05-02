import 'package:get/get.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/product_details/product_details_controller.dart';
import 'package:store/Screens/products/products_controller.dart';

class ProductsBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<ProductDetailsController>(ProductDetailsController());

    Get.put<ProductsController>(ProductsController());
  // Get.put<CommentsController>(CommentsController());
   Get.put<ProductDetailsController>(ProductDetailsController());

  }

}