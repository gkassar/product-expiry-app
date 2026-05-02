// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  Welcome({
    required this.data,
    required this.success,
  });

  List<Datum> data;
  bool success;

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    success: json["success"],
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "success": success,
  };
}

class Datum {
  Datum({
    required this.name,
    required this.image,
    required this.productId,
    required this.price,
    required this.likes,
    required this.views,
    required this.comments_no,
  });

  String name;
  String image;
  int productId;
  int price;
  int likes;
  int views;
  int comments_no;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    name: json["name"],
    image: json["image"],
    productId: json["product_id"],
    price: json["price"],
    likes: json["likes"],
    views: json["views"],
    comments_no: json["comments_no"]
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "image": image,
    "product_id": productId,
    "price": price,
  };
}
