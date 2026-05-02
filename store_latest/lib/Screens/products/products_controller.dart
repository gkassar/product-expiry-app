import 'package:get/get.dart';
import 'package:store/Screens/products/products_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/products_model.dart';

class ProductsController extends GetxController{
  List<Datum> productsList=[];
 ProductsService _service=ProductsService();
var isLoading=true.obs;
var like=false;
var currentId=0;
@override
  void onInit() {

    super.onInit();
  }
  @override
  void onReady()async {
    productsList= await _service.getProducts(UserInformation.User_Token);

    isLoading(false);
    super.onReady();
  }


}