import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:store/Screens/profile/profile_screen.dart';
import 'package:store/Screens/search/search_screen.dart';
import 'package:store/Screens/sort.dart';
import 'package:store/Screens/getx_bindings/profile_binding.dart';
import '../constants.dart';
import 'products/products_screen.dart';
import 'add_product/addProduct.dart';

class Home extends StatefulWidget {


  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {

  int currentIndex=0;
  final screens=[
    ProductsScreen(),
    ProfileScreen(),

    AddProduct(),
    SearchScreen(),

    //Sort(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: kOrange,
        unselectedItemColor: kGrey,
        iconSize: 30,
        currentIndex: currentIndex,
        backgroundColor: kMainColor,

        onTap: (Index)

        {
           setState(() {
             currentIndex=Index;

           }

           );
        },
        items: [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'.tr,


          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile'.tr,

          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add Product'.tr,

          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search'.tr,

          ),

         // BottomNavigationBarItem(
         //   icon: Icon(Icons.sort),
         //   label: 'Sort'.tr,
         //
         //  ),

        ],
      ),
    );
  }
}
