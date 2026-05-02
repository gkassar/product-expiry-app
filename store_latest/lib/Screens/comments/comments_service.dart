
import 'dart:convert';
import 'package:http/http.dart' as http ;
import 'package:store/config/server_covig.dart';
import 'package:store/config/user_information.dart';
import 'package:store/models/comment_model.dart';

class CommentsService {

  var message ;
  Future<bool> onClickComment(String token, String comment ) async {
    var url = Uri.parse(
        ServerConfig.domainNameServer + ServerConfig.add_comment +UserInformation.Product_id+'?comment='+ comment);
    var response = await http.get(url,
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ' + token,
        }

    );


    if(response.statusCode==200){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return true;
    }
    else if(response.statusCode==401){
      var jsonResponse = jsonDecode(response.body);
      message=jsonResponse['message'];
      return false;
    }
    else{
      return false;
    }

  }
  Future<List<Datum>>getComments(String token,String id)async{
    var url2 = Uri.parse(
        ServerConfig.domainNameServer + ServerConfig.return_comments+id);
    var response = await http.get(url2,
        headers: {
          'Accept': 'application/json',
          'Authorization':'Bearer '+token,
        }

    );
    // print(response.statusCode);
    // print(response.body);

    if(response.statusCode==200){

      var comments = welcomeFromJson(response.body);
      return comments.data;
    }else {
      return [];
    }
  }
  }
