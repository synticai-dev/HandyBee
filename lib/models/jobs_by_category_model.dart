import 'dart:convert';

JobByCategoryModel jobByCategoryModelFromJson(String str) => JobByCategoryModel.fromJson(json.decode(str));

String jobByCategoryModelToJson(JobByCategoryModel data) => json.encode(data.toJson());

class JobByCategoryModel {
  final bool? success;
  final List<Datum>? data;

  JobByCategoryModel({this.success, this.data});

  factory JobByCategoryModel.fromJson(Map<String, dynamic> json) => JobByCategoryModel(success: json["success"] as bool?, data: json["data"] == null ? [] : List<Datum>.from((json["data"] as List).map((x) => Datum.fromJson(x))));

  Map<String, dynamic> toJson() => {"success": success, "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson()))};
}

class Datum {
  final int? id;

  final int? totalAddOns;
  final int? technicianId;
  final int? categoryId;
  final String? name;

  final String? skillName;

  final String? categoryName;
  final double? amount;
  final String? description;
  final String? media;
  final String? city;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Datum({this.id, this.technicianId, this.categoryId, this.name, this.amount, this.description, this.media, this.city, this.status, this.createdAt, this.updatedAt, this.categoryName, this.skillName, this.totalAddOns});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    categoryName: json["category_name"] ?? "",
    skillName: json["skill_name"] ?? "",
    totalAddOns: json["total_addons"] ?? 0,
    id: json["id"] as int?,
    technicianId: json["technician_id"] as int?,
    categoryId: json["category_id"] as int?,
    name: json["name"] as String?,
    amount: json["amount"] == null ? null : double.tryParse(json["amount"].toString()),
    description: json["description"] as String?,
    media: json["media"] as String?,
    city: json["city"] as String?,
    status: json["status"] as String?,
    createdAt: json["created_at"] == null ? null : DateTime.tryParse(json["created_at"].toString()),
    updatedAt: json["updated_at"] == null ? null : DateTime.tryParse(json["updated_at"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "total_addons": totalAddOns,
    "skill_name": skillName,
    "category_name": categoryId,
    "id": id,
    "technician_id": technicianId,
    "category_id": categoryId,
    "name": name,
    "amount": amount,
    "description": description,
    "media": media,
    "city": city,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
