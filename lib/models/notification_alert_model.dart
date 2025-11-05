// To parse this JSON data, do
//
//     final notificationAlertsModel = notificationAlertsModelFromJson(jsonString);

import 'dart:convert';

NotificationAlertsModel notificationAlertsModelFromJson(String str) => NotificationAlertsModel.fromJson(json.decode(str));

String notificationAlertsModelToJson(NotificationAlertsModel data) => json.encode(data.toJson());

class NotificationAlertsModel {
  bool success;
  Data data;

  NotificationAlertsModel({required this.success, required this.data});

  factory NotificationAlertsModel.fromJson(Map<String, dynamic> json) => NotificationAlertsModel(success: json["success"], data: Data.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"success": success, "data": data.toJson()};
}

class Data {
  int id;
  int userId;
  bool job;
  bool promotion;
  bool wallet;
  DateTime createdAt;
  DateTime updatedAt;

  Data({required this.id, required this.userId, required this.job, required this.promotion, required this.wallet, required this.createdAt, required this.updatedAt});

  factory Data.fromJson(Map<String, dynamic> json) => Data(id: json["id"], userId: json["user_id"], job: json["job"], promotion: json["promotion"], wallet: json["wallet"], createdAt: DateTime.parse(json["created_at"]), updatedAt: DateTime.parse(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "user_id": userId, "job": job, "promotion": promotion, "wallet": wallet, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}
