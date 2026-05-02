import 'package:get/get.dart';
import 'package:store/Screens/add_product/addproducts_controller.dart';
import 'package:store/Screens/comments/comments_controller.dart';
import 'package:store/Screens/edit_product/edit_product_controller.dart';
import 'package:store/Screens/home.dart';
import 'package:store/Screens/product_details/product_details_controller.dart';
import 'package:store/Screens/products/products_controller.dart';
import 'package:store/Screens/profile/profile_controller.dart';
import 'package:store/Screens/search/searche_controller.dart';

class HomeBinding implements Bindings{
  @override
  void dependencies() {
    Get.put<ProfileController>(ProfileController());
    Get.put<SearchController>(SearchController());
    Get.put<ProductsController>(ProductsController());
    Get.put<AddProductController>(AddProductController());
    Get.put<ProductDetailsController>(ProductDetailsController());
    Get.put<EditProductController>(EditProductController());

    Get.put<CommentsController>(CommentsController());

  }

}