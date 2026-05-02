import 'package:get/get.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/edit_product/edit_product_controller.dart';
import 'package:store/Screens/search/searche_controller.dart';

class SearchBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<SearchController>(SearchController());
  // Get.put<CommentsController>(CommentsController());
    Get.put<EditProductController>(EditProductController());

  }

}