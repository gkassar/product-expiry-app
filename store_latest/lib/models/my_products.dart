// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson2(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson2(Welcome data) => json.encode(data.toJson());

class Welcome {
  Welcome({
    required this.data,
    required this.success,
  });

  List<Datum2> data;
  bool success;

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    data: List<Datum2>.from(json["data"].map((x) => Datum2.fromJson(x))),
    success: json["success"],
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "success": success,
  };
}

class Datum2 {
  Datum2({
    required this.name,
    required this.image,
    required this.productId,
    required this.views,
    required this.likes,
    required this.commentsNo,
    required this.price,
  });

  String name;
  String image;
  int productId;
  int views;
  int likes;
  int commentsNo;
  int price;

  factory Datum2.fromJson(Map<String, dynamic> json) => Datum2(
    name: json["name"],
    image: json["image"],
    productId: json["product_id"],
    views: json["views"],
    likes: json["likes"],
    commentsNo: json["comments_no"],
    price: json["price"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "image": image,
    "product_id": productId,
    "views": views,
    "likes": likes,
    "comments_no": commentsNo,
    "price": price,
  };
}
