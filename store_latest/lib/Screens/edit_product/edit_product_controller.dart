import 'package:get/get.dart';
import 'package:store/config/server_covig.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/product_edit.dart';

import 'edit_product_service.dart';

class EditProductController extends GetxController{


  var id;
  var encodedImage='';
  var imageName='';
  var name='';
  var quantity='';
  var price='';
  var firstDiscount='';
  var firstDate='';
  var secondDiscount='';
  var secondDate='';
  var thirdDiscount='';
  var expirationDate='';
  var category='';
  var message;
  var editProductStatus=false;
  var deleteStatus=false;
  var count=0.obs;
  List<double>discounts=[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
  List<dynamic>Dates=['','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''];
  void updateLists(List dis,List Dat,int count){

    dis.length=count;
    Dat.length=count-1;


  }
  @override
  void onInit() {
    id=0;
    super.onInit();
  }
  EditProductService service = EditProductService();
  Future<void> editProductOnClick() async {
    ProductEdit productEdit = ProductEdit(
      encodedImage: encodedImage,
      imageName: imageName,
      name: name,
      quantity: quantity,
      price: price,
      discounts: discounts,
      count: count.value,
      dates: Dates,
      // firstDiscount: firstDiscount,
      // firstDate: firstDate,
      // secondDiscount: secondDiscount,
      //secondDate: secondDate,
      //thirdDiscount: thirdDiscount,
      category: category,



    );

    editProductStatus = await service.editProduct(productEdit,UserInformation.User_Token,ServerConfig.user_products);
    message=service.message;

    if(message is List){
      String temp ='';
      for(String s in message)temp += s + '\n';
      message=temp;


    }
  }
  Future<void> deleteOnClick() async {


    deleteStatus = await service.deleteProduct(UserInformation.User_Token);
    message=service.message;

    if(message is List){
      String temp ='';
      for(String s in message)temp += s + '\n';
      message=temp;


    }
  }

}