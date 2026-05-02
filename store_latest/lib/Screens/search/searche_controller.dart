/*import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:store/Screens/search/seach_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/search_model.dart';

class SearchController extends GetxController{
  List<Datum> searchList=[];
  var search;
  //var message;


  var searchStatus;
  @override
  void onInit() {
    search='';
    //message='';
    searchStatus='';
    super.onInit();
  }

var isLoading=false.obs;



  SearchService service = SearchService();

  Future<void> searchOnClick() async {

    searchList = await service.onClickSearch(UserInformation.User_Token,search);


    //message=service.message;


  }





}*/

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:store/Screens/search/seach_service.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/search_model.dart';

class SearchController extends GetxController{
  List<Datum> searchList=[];
  var search;
  //var message;
  var isLoading=true.obs;

  var searchStatus;
  @override
  void onInit() {
    search='';
    //message='';
    searchStatus='';
    super.onInit();
  }





  SearchService service = SearchService();

  Future<void> searchOnClick() async {

    searchList = await service.onClickSearch(UserInformation.User_Token,search);

    isLoading(false);

    //message=service.message;


  }





}