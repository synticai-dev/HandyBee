import 'dart:convert';

CategoriesModel categoriesModelFromJson(String str) => CategoriesModel.fromJson(json.decode(str));

String categoriesModelToJson(CategoriesModel data) => json.encode(data.toJson());

class CategoriesModel {
  final bool? success;
  final String? message;
  final List<Datum>? data;

  CategoriesModel({this.success, this.message, this.data});

  factory CategoriesModel.fromJson(Map<String, dynamic> json) => CategoriesModel(success: json["success"] ?? false, message: json["message"] ?? "", data: json["data"] == null ? [] : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))));

  Map<String, dynamic> toJson() => {"success": success, "message": message, "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson()))};
}

class Datum {
  final int? id;
  final String? name;
  final String? description;
  final String? icon;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Datum({this.id, this.name, this.description, this.icon, this.createdAt, this.updatedAt});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"] ?? 0,
    name: json["name"] ?? "",
    description: json["description"] ?? "",
    icon: json["icon"]?.toString(),
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {"id": id, "name": name, "description": description, "icon": icon, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}
