import 'dart:convert';

NotificationModel notificationModelFromJson(String str) => NotificationModel.fromJson(json.decode(str));

String notificationModelToJson(NotificationModel data) => json.encode(data.toJson());

class NotificationModel {
  final bool? success;
  final List<Datum>? data;

  NotificationModel({this.success, this.data});

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(success: json["success"] as bool?, data: json["data"] != null ? List<Datum>.from((json["data"] as List).map((x) => Datum.fromJson(x))) : []);

  Map<String, dynamic> toJson() => {"success": success, "data": data != null ? List<dynamic>.from(data!.map((x) => x.toJson())) : []};
}

class Datum {
  final int? id;
  final int? userId;
  final String? title;
  final String? description;
  final String? titleNe;
  final String? descriptionNe;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Datum({this.id, this.userId, this.title, this.description, this.titleNe, this.descriptionNe, this.createdAt, this.updatedAt});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"] is int ? json["id"] : int.tryParse("${json["id"]}"),
    userId: json["user_id"] is int ? json["user_id"] : int.tryParse("${json["user_id"]}"),
    title: json["title"] as String?,
    description: json["description"] as String?,
    titleNe: json["title_ne"] as String?,
    descriptionNe: json["description_ne"] as String?,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"].toString()) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {"id": id, "user_id": userId, "title": title, "description": description, "title_ne": titleNe, "description_ne": descriptionNe, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}
