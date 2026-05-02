import 'package:get/get.dart';
import 'package:store/Screens/register/signup_service.dart';
import 'package:store/models/user.dart';

class SignupController extends GetxController {
  var userName = '';
  var email = '';
  var password = '';
  var confirmPassword = '';
  var phoneNumber = '';
var pasStatus=true.obs;
var confirmPasStatus=true.obs;
  var signupStatus = false;
var message;

  SignupService service = SignupService();
  void changepasStatus(){

    pasStatus(! (pasStatus.value));


  }
  void changeconfirmPasStatus(){

    confirmPasStatus(! (confirmPasStatus.value));


  }
  Future<void> registerOnClick() async {
    User user = User(
        userName: userName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        phoneNumber: phoneNumber);
    signupStatus = await service.register(user);
    message=service.message;

    if(message is List){
      String temp ='';
      for(String s in message)temp += s + '\n';
        message=temp;


    }
  }
}
