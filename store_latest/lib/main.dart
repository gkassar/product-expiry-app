import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:store/Screens/getx_bindings/home_binding.dart';
import 'package:store/Screens/getx_bindings/likes_binding.dart';
import 'package:store/Screens/getx_bindings/price_binding.dart';
import 'package:store/Screens/getx_bindings/signup_binding.dart';
import 'package:store/Screens/getx_bindings/views_binding.dart';
import 'package:store/Screens/likes_sorted.dart';
import 'package:store/Screens/profile/profile_screen.dart';
import 'package:store/Screens/register/SignupScreen.dart';

import 'package:store/Screens/edit_product/edit_product.dart';
import 'package:store/Screens/getx_bindings/login_binding.dart';
import 'package:store/Screens/product_details/product_details.dart';
import 'package:store/Screens/splash/splash_screen.dart';
import 'package:store/translations.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'Screens/comments/comments_screen.dart';
import 'Screens/getx_bindings/add_product_binding.dart';
import 'Screens/getx_bindings/comments_bindig.dart';
import 'Screens/getx_bindings/edit_product_binding.dart';
import 'Screens/getx_bindings/first_screen_binding.dart';
import 'Screens/getx_bindings/product_details_binding.dart';
import 'Screens/getx_bindings/profile_binding.dart';
import 'Screens/getx_bindings/search_binding.dart';
import 'Screens/getx_bindings/splash_binding.dart';
import 'Screens/home.dart';
import 'Screens/log_in/login_screen.dart';
import 'Screens/price_list.dart';
import 'Screens/products/products_screen.dart';
import 'package:store/Screens/add_product/addProduct.dart';


import 'Screens/search/search_screen.dart';
import 'Screens/sort.dart';
import 'Screens/views_sort.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
translations:  Translation(),
locale: Locale('en'),
fallbackLocale: Locale('en'),
initialRoute: '/splash',

      getPages: [

        GetPage(name: '/login', page: ()=>LoginScreen(),binding: LoginBinding()),
        GetPage(name: '/signup', page: ()=>SignupScreen(),binding: SignupBinding()),
        GetPage(name: '/home', page: ()=>Home(),binding: HomeBinding(),),
        GetPage(name: '/products', page: ()=>ProductsScreen(),binding: ProductsBinding()),
        GetPage(name: '/splash', page: ()=>SplashScreen(),binding: SplashBinding()),
        GetPage(name: '/comments', page: ()=>CommentsScreen(),binding: CommentsBinding()),
        GetPage(name: '/edit', page: ()=>EditProduct(),binding: EditProductBinding()),
        GetPage(name: '/add', page: ()=>AddProduct(),binding: AddProductBinding()),
        GetPage(name: '/search', page: ()=>SearchScreen(),binding: SearchBinding()),
        GetPage(name: '/details', page: ()=>ProductDetails(),binding: ProductDetailsBinding()),
        GetPage(name: '/profile', page: ()=>ProfileScreen(),binding: ProfileBinding()),
        GetPage(name: '/sort', page: ()=>Sort()),
        GetPage(name: '/likes', page: ()=>LikesSorted(),binding: LikesBinding()),
        GetPage(name: '/price', page: ()=>PriceSorted(),binding: PriceBinding()),
        GetPage(name: '/views', page: ()=>ViewsSorted(),binding: ViewsBinding()),

      ],


      builder: EasyLoading.init(),

      // routes:
      // {
      //
      //   LoginScreen.id:(context)=>LoginScreen(),
      //   SignupScreen.id:(context)=>SignupScreen(),
      //   FirstScreen.id:(context)=>FirstScreen(),
      //   AddProduct.id:(context)=>AddProduct(),
      //   ProductDetails.id:(context)=>ProductDetails(),
      //   Profile.id:(context)=>Profile(),
      //   EditProduct.id:(context)=>EditProduct(),
      //   Home.id:(context)=>Home(),
      //   CommentsScreen.id:(context)=>CommentsScreen(),
      //   Sort.id:(context)=>Sort(),
      //
      // },
    );

  }
}



