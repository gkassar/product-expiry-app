import 'package:get/get.dart';
import 'package:store/Screens/add_product/addproducts_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/product_send.dart';

class AddProductController extends GetxController{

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
  var addProductStatus=false;
  var count=0.obs;
  // var discount1;
  // var discount2;
  // var discount3;
  // var discount4=0;
  // var discount5=0;
  // var discount6=0;
  // var discount7=0;
List<double>discounts=[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
List<dynamic>Dates= ['','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','','',''];

void updateLists(List dis,List Dat,int count){

  dis.length=count;
  Dat.length=count-1;


}

  AddProductService service = AddProductService();

  Future<void> addProductOnClick() async {
    Product product = Product(
       encodedImage: encodedImage,
       imageName: imageName,
      name: name,
      quantity: quantity,
      price: price,
      count: count.value,
      discounts: discounts,
      dates: Dates,
      //firstDiscount: firstDiscount,
      //firstDate: firstDate,
      //secondDiscount: secondDiscount,
      //secondDate: secondDate,
      //thirdDiscount: thirdDiscount,
      expirationDate: expirationDate,
      category: category,




    );

    addProductStatus = await service.addProduct(product,UserInformation.User_Token);
    message=service.message;

    if(message is List){
      String temp ='';
      for(String s in message)temp += s + '\n';
      message=temp;


    }
  }
  @override
  void onInit() {
   // discount1=0;
   // discount2=0;
   // discount3=0;
    super.onInit();
  }
}