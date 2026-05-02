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
    required this.productId,
    required this.name,
    required this.image,
    required this.expiration,
    required this.category,
    required this.quantity,
    required this.likes,
    required this.views,
    required this.commentsNo,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.price,
    required this.personallyLiked,
    required this.userName,
    required this.phone,
    required this.email,
  });

  int productId;
  String name;
  String image;
  DateTime expiration;
  String category;
  int quantity;
  int likes;
  int views;
  int commentsNo;
  DateTime createdAt;
  DateTime updatedAt;
  int userId;
  int price;
  bool personallyLiked;
  String userName;
  int phone;
  String email;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    productId: json["product_id"],
    name: json["name"],
    image: json["image"],
    expiration: DateTime.parse(json["expiration"]),
    category: json["category"],
    quantity: json["quantity"],
    likes: json["likes"],
    views: json["views"],
    commentsNo: json["comments_no"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    userId: json["user_id"],
    price: json["price"],
    personallyLiked: json["personally_liked"],
    userName: json["user_name"],
    phone: json["phone"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "name": name,
    "image": image,
    "expiration": expiration.toIso8601String(),
    "category": category,
    "quantity": quantity,
    "likes": likes,
    "views": views,
    "comments_no": commentsNo,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "user_id": userId,
    "price": price,
    "personally_liked": personallyLiked,
    "user_name": userName,
    "phone": phone,
    "email": email,
  };
}
