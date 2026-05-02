
import 'package:get/get.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/products/products_controller.dart';

class ViewsBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<ProductsController>(ProductsController());
   // Get.put<CommentsController>(CommentsController());
  }

}