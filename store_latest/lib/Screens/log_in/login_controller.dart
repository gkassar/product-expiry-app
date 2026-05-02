import 'package:get/get.dart';
import 'package:store/Screens/log_in/login_service.dart';
import 'package:store/models/user.dart';
import 'package:store/storage/secure_storage.dart';


class LoginController extends GetxController{

var email;
var password;

var loginStatus ;
var message;
var pasStatus;
var checkBoxStatus;
var selectedLang;
var selectedLangBool;
late LoginService service=LoginService();



@override
  void onInit() {
    email='';
    password='';
    loginStatus=false;
    message='';
    checkBoxStatus=false.obs;
    pasStatus=true.obs;
    selectedLang='en';
    selectedLangBool=true.obs;
     service=LoginService();
    super.onInit();
  }


void changepasStatus(){

pasStatus(! (pasStatus.value));


}
void changeCheckBoxStatus()async{

  checkBoxStatus(! (checkBoxStatus.value));



}
void changeSelectedLang()async{
  if(selectedLang=='ar'){
     selectedLangBool.value=false;
  }
  else{
    selectedLangBool.value=true;
  }
}








Future<void> loginOnClick() async {
  User user = User(

      email: email,
      password: password,
  );

  loginStatus = await service.login(user,checkBoxStatus.value);
  message=service.message;

  if(message is List){
    String temp ='';
    for(String s in message)temp += s + '\n';
    message=temp;


  }
}


}