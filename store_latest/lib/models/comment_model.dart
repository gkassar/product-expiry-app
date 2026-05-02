// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

Welcome welcomeFromJson(String str) => Welcome.fromJson(json.decode(str));

String welcomeToJson(Welcome data) => json.encode(data.toJson());

class Welcome {
  Welcome({
    required this.success,
    required this.data,
  });

  bool success;
  List<Datum> data;

  factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(
    success: json["success"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  Datum({
    required this.commentId,
    required this.comments,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
    required this.productId,
    required this.userName,
  });

  int commentId;
  String comments;
  DateTime createdAt;
  DateTime updatedAt;
  int userId;
  int productId;
  String userName;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    commentId: json["comment_id"],
    comments: json["Comments"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    userId: json["user_id"],
    productId: json["product_id"],
    userName: json["user_name"],
  );

  Map<String, dynamic> toJson() => {
    "comment_id": commentId,
    "Comments": comments,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "user_id": userId,
    "product_id": productId,
    "user_name": userName,
  };
}
