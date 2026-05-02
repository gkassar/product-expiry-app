import 'dart:ffi';

class Product{
  String? encodedImage;
  String? imageName;
  String? name;
  String? quantity;
  String? price;
  int count;
 List discounts;
 List dates;

 // String? firstDiscount;
  //String? firstDate;
  //String? secondDiscount;
  //String? secondDate;
  //String? thirdDiscount;
  String? expirationDate;
  String? category;


 Product({
   this.encodedImage,
   this.imageName,
   this.name,
   this.quantity,
   this.price,
   required this.count,
   required this.discounts,
   required this.dates,
  // this.firstDiscount,
   //this.firstDate,
   //this.secondDiscount,
   //this.secondDate,
   //this.thirdDiscount,
   this.expirationDate,
   this.category,

  });
}