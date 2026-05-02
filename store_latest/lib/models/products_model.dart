// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  Welcome({
    required this.data,
  });

  List<Datum> data;

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  Datum({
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

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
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
