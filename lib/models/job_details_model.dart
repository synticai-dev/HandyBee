import 'dart:convert';

JobDetailsModel jobDetailsModelFromJson(String str) => JobDetailsModel.fromJson(json.decode(str));

String jobDetailsModelToJson(JobDetailsModel data) => json.encode(data.toJson());

class JobDetailsModel {
  final bool success;
  final Data? data;

  JobDetailsModel({required this.success, this.data});

  factory JobDetailsModel.fromJson(Map<String, dynamic> json) => JobDetailsModel(success: json["success"] ?? false, data: json["data"] != null ? Data.fromJson(json["data"]) : null);

  Map<String, dynamic> toJson() => {"success": success, "data": data?.toJson()};
}

class Data {
  final dynamic technician;
  final Task? task;

  Data({this.technician, this.task});

  factory Data.fromJson(Map<String, dynamic> json) => Data(technician: json["technician"], task: json["task"] != null ? Task.fromJson(json["task"]) : null);

  Map<String, dynamic> toJson() => {"technician": technician, "task": task?.toJson()};
}

class Task {
  final int id;
  final int technicianId;
  final int categoryId;
  final String name;
  final double amount;
  final String? description;
  final String? media;
  final String? mediaType;
  final String city;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int totalAddons;
  final String skillName;
  final String categoryName;
  final double rating;
  final List<Addon> addons;

  Task({
    required this.id,
    required this.technicianId,
    required this.categoryId,
    required this.name,
    required this.amount,
    this.description,
    this.media,
    this.mediaType,
    required this.city,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.totalAddons,
    required this.skillName,
    required this.categoryName,
    required this.rating,
    required this.addons,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json["id"] ?? 0,
    technicianId: json["technician_id"] ?? 0,
    categoryId: json["category_id"] ?? 0,
    name: json["name"] ?? "",
    amount: (json["amount"] ?? 0).toDouble(),
    description: json["description"],
    media: json["media"],
    mediaType: json["media_type"],
    city: json["city"] ?? "",
    status: json["status"] ?? "",
    createdAt: json["created_at"] != null ? DateTime.parse(json["created_at"]) : DateTime.now(),
    updatedAt: json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : DateTime.now(),
    totalAddons: json["total_addons"] ?? 0,
    skillName: json["skill_name"] ?? "",
    categoryName: json["category_name"] ?? "",
    rating: (json["rating"] is int || json["rating"] is double) ? (json["rating"] ?? 0).toDouble() : double.tryParse(json["rating"].toString()) ?? 0.0,
    addons: json["addons"] != null ? List<Addon>.from(json["addons"].map((x) => Addon.fromJson(x))) : [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "technician_id": technicianId,
    "category_id": categoryId,
    "name": name,
    "amount": amount,
    "description": description,
    "media": media,
    "media_type": mediaType,
    "city": city,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "total_addons": totalAddons,
    "skill_name": skillName,
    "category_name": categoryName,
    "rating": rating,
    "addons": List<dynamic>.from(addons.map((x) => x.toJson())),
  };
}

class Addon {
  final int id;
  final int taskId;
  final String name;
  final String? description;
  final String status;
  final double amount;
  final DateTime createdAt;
  final DateTime updatedAt;

  Addon({required this.id, required this.taskId, required this.name, this.description, required this.status, required this.amount, required this.createdAt, required this.updatedAt});

  factory Addon.fromJson(Map<String, dynamic> json) => Addon(
    id: json["id"] ?? 0,
    taskId: json["task_id"] ?? 0,
    name: json["name"] ?? "",
    description: json["description"],
    status: json["status"] ?? "",
    amount: (json["amount"] ?? 0).toDouble(),
    createdAt: json["created_at"] != null ? DateTime.parse(json["created_at"]) : DateTime.now(),
    updatedAt: json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : DateTime.now(),
  );

  Map<String, dynamic> toJson() => {"id": id, "task_id": taskId, "name": name, "description": description, "status": status, "amount": amount, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}
