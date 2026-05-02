import 'package:get/get.dart';
import 'package:store/Screens/log_in/login_controller.dart';
import 'package:store/Screens/profile/profile_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/user_info-model.dart';
import 'package:store/models/my_products.dart';

class ProfileController extends GetxController{

  List<Datum> userInfoList=[];

  //var isLoading=true.obs;
 List<Datum2>myProductsList=[];



var message;
late ProfileService service=ProfileService();
 var selectedLang2 ;
 var selectedLangBool;
 var deleteStatus;
var logOutStatus ;
  @override
  void onInit() {
    selectedLang2=LoginController().selectedLang;
    selectedLangBool=true.obs;
    message='';
    service=ProfileService();
     logOutStatus=false;
     deleteStatus=false;
    super.onInit();
  }
  @override
  void onReady()async {
    userInfoList= await service.getUserInfo(UserInformation.User_Token);
    myProductsList= await service.getProducts(UserInformation.User_Token);
    //isLoading(false);
    super.onReady();
  }
 void changeSelectedLang()async{
   if(selectedLang2=='ar'){
     selectedLangBool.value=false;
   }
   else{
     selectedLangBool.value=true;
   }
 }

 Future<void> logOutOnClick() async {




   logOutStatus = await service.logout(UserInformation.User_Token);
   message=service.message;
   if(message is List){
     String temp ='';
     for(String s in message)temp += s + '\n';
     message=temp;


   }
 }
Future<void> deleteOnClick() async {




  deleteStatus = await service.delete(UserInformation.User_Token);
  message=service.message;
  if(message is List){
    String temp ='';
    for(String s in message)temp += s + '\n';
    message=temp;


  }
}



}