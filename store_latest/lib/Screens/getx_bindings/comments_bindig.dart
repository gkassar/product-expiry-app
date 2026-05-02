import 'package:get/get.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/products/products_controller.dart';

class CommentsBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<CommentsController>(CommentsController());
    Get.put<ProductsController>(ProductsController());
  }

}