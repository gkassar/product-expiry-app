import 'dart:async';

import 'package:get/get.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/comment_model.dart';

import 'comments_service.dart';

class CommentsController extends GetxController{
  List<Datum>commentsList=[];
  var productId;
  var comment;
  var commentStatus=false;
  var message;
  var isLoading=true.obs;

  @override
  void onInit() async{
    productId='';
    comment='';

    super.onInit();
  }

  CommentsService service = CommentsService();
  Future<void> addCommentOnClick() async {

    commentStatus = await service.onClickComment(UserInformation.User_Token,comment);
    message=service.message;



  }
  Future<void> showCommentsOnClick() async {

    commentsList=await service.getComments(UserInformation.User_Token,UserInformation.Product_id);
     message=service.message;
    isLoading(false);


  }

  @override
  void onReady() async{
   // commentsList=await service.getComments(UserInformation.User_Token);
   // isLoading(false);
   // print("kjhbub");

    super.onReady();
  }



}