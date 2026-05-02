import 'package:store/Screens/search/searche_controller.dart';

class ServerConfig {
//String search1=SearchController().search;
  static const domainNameServer='http://192.168.43.158:8000/';
  static const image_server='http://192.168.43.158:80/';

//String j = SearchController().search;
//auth

   static  const register='api/auth/sign-up';
  static  const login='api/auth/login';
  static  const check_valid='api/auth/check_valid';
  static const getProducts='api/products/returnAll';
  static const logout='api/auth/logout';
  static const add_product='api/products';
  static const delete='api/users/';
  static const user_info='api/users';
 static const  search='api/products/search?search=';
  static const user_products='api/products/MyProducts';
  static const edit_product='api/products/';
  static const delete_product='api/products/';
  static const add_comment='api/products/addComments/';
  static const return_comments='api/products/returnComments/';
  static const add_like='api/products/addLikes/';
  static const remove_like='api/products/removeLikes/';
  static const product_details='api/products/show/';


}