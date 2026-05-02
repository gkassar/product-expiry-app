import 'package:get/get.dart';
import 'package:store/Screens/product_details/product_details_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/product_details.dart';

class ProductDetailsController extends GetxController{

List<Datum>getProductInfoList=[];
//List<UserDatum>getUserInfoList=[];
ProductsDetailsService _service=ProductsDetailsService();

//late  var id;
 //late bool likeStatus;

 bool removeLikeStatus=false;
  bool addLikeStatus=false;
//bool likeStatus=  getLikeStatus();

  @override
  void onInit()async {



    super.onInit();
  }
  //
  // void changeLikeStatus(){
  //       likeStatus != likeStatus;
  // }
  Future<void> removeLikeOnClick() async {


    removeLikeStatus = await _service.removeLike(UserInformation.User_Token);
  }
  Future<void> addLikeOnClick() async {


    addLikeStatus = await _service.addLike(UserInformation.User_Token);
  }
@override
  void onReady() async{
//  getProductInfoList=await _service.getProductInfo(UserInformation.User_Token,id);
 // getUserInfoList=await _service.getUserInfo(UserInformation.User_Token,id);
  // if(getProductInfoList[0].personallyLiked==0){
  //   likeStatus=false;
  // }else{
  //   likeStatus=true;
  // }

    super.onReady();
  }

}