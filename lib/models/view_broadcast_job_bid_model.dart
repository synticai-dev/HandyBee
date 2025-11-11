// To parse this JSON data, do
//
//     final viewBroadcastJobBidModel = viewBroadcastJobBidModelFromJson(jsonString);

import 'dart:convert';

ViewBroadcastJobBidModel? viewBroadcastJobBidModelFromJson(String? str) => str == null ? null : ViewBroadcastJobBidModel.fromJson(json.decode(str));

String viewBroadcastJobBidModelToJson(ViewBroadcastJobBidModel? data) => json.encode(data?.toJson());

DateTime? _parseDateTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
  final s = v.toString();
  if (s.isEmpty) return null;
  try {
    return DateTime.parse(s);
  } catch (_) {
    // try parse common formats if needed or return null
    return null;
  }
}

int? _parseInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  final s = v.toString();
  return int.tryParse(s);
}

String? _parseString(dynamic v) {
  if (v == null) return null;
  return v.toString();
}

class ViewBroadcastJobBidModel {
  bool? success;
  Data? data;
  Task? task;
  int? bidId;

  ViewBroadcastJobBidModel({this.success, this.data, this.task, this.bidId});

  factory ViewBroadcastJobBidModel.fromJson(Map<String, dynamic> json) => ViewBroadcastJobBidModel(
    success: json["success"] == null ? null : json["success"] == true,

    bidId: json["bid_id"] == null ? 0 : json["bid_id"],

    data: json["data"] == null ? null : Data.fromJson(Map<String, dynamic>.from(json["data"])),
    task: json["task"] == null ? null : Task.fromJson(Map<String, dynamic>.from(json["task"])),
  );

  Map<String, dynamic> toJson() => {"bid_id": bidId, "success": success, "data": data?.toJson(), "task": task?.toJson()};
}

class Data {
  int? id;
  int? userId;
  int? skillId;
  int? categoryId;
  String? name;
  String? address;
  String? phone;
  String? reportMedia;
  String? certificateMedia;
  String? profileMedia;
  String? status;
  int? isOnline;
  String? remarks;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? rating;
  int? totalJobs;
  String? categoryName;
  String? language;
  dynamic chatId;

  Data({
    this.id,
    this.userId,
    this.skillId,
    this.categoryId,
    this.name,
    this.address,
    this.phone,
    this.reportMedia,
    this.certificateMedia,
    this.profileMedia,
    this.status,
    this.isOnline,
    this.remarks,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.rating,
    this.totalJobs,
    this.categoryName,
    this.language,
    this.chatId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: _parseInt(json["id"]),
    userId: _parseInt(json["user_id"]),
    skillId: _parseInt(json["skill_id"]),
    categoryId: _parseInt(json["category_id"]),
    name: _parseString(json["name"]),
    address: _parseString(json["address"]),
    phone: _parseString(json["phone"]),
    reportMedia: _parseString(json["report_media"]),
    certificateMedia: _parseString(json["certificate_media"]),
    profileMedia: _parseString(json["profile_media"]),
    status: _parseString(json["status"]),
    isOnline: _parseInt(json["is_online"]),
    remarks: _parseString(json["remarks"]),
    description: json.containsKey("description") ? (json["description"] == null ? null : json["description"].toString()) : null,
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
    rating: _parseInt(json["rating"]),
    totalJobs: _parseInt(json["total_jobs"]),
    categoryName: _parseString(json["category_name"]),
    language: _parseString(json["language"]),
    chatId: json.containsKey("chat_id") ? json["chat_id"] : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "skill_id": skillId,
    "category_id": categoryId,
    "name": name,
    "address": address,
    "phone": phone,
    "report_media": reportMedia,
    "certificate_media": certificateMedia,
    "profile_media": profileMedia,
    "status": status,
    "is_online": isOnline,
    "remarks": remarks,
    "description": description,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "rating": rating,
    "total_jobs": totalJobs,
    "category_name": categoryName,
    "language": language,
    "chat_id": chatId,
  };
}

class Task {
  int? id;
  int? userId;
  int? categoryId;
  int? packageId;
  String? name;
  String? description;
  String? city;
  String? address;
  dynamic media;
  int? budget;
  DateTime? date;
  int? isBooking;
  DateTime? time;
  dynamic estimatedTime;
  dynamic gender;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? totalPackages;
  String? skillName;
  String? categoryName;
  dynamic rating;
  bool? isBidding;
  List<TaskPackage> taskPackages;
  List<AllAddon> allAddons;
  Client? client;
  List<dynamic> taskMedia;

  Task({
    this.id,
    this.userId,
    this.categoryId,
    this.packageId,
    this.name,
    this.description,
    this.city,
    this.address,
    this.media,
    this.budget,
    this.date,
    this.isBooking,
    this.time,
    this.estimatedTime,
    this.gender,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.totalPackages,
    this.skillName,
    this.categoryName,
    this.rating,
    this.isBidding,
    List<TaskPackage>? taskPackages,
    List<AllAddon>? allAddons,
    this.client,
    List<dynamic>? taskMedia,
  }) : taskPackages = taskPackages ?? [],
       allAddons = allAddons ?? [],
       taskMedia = taskMedia ?? [];

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: _parseInt(json["id"]),
    userId: _parseInt(json["user_id"]),
    categoryId: _parseInt(json["category_id"]),
    packageId: _parseInt(json["package_id"]),
    name: _parseString(json["name"]),
    description: _parseString(json["description"]),
    city: _parseString(json["city"]),
    address: _parseString(json["address"]),
    media: json.containsKey("media") ? json["media"] : null,
    budget: _parseInt(json["budget"]),
    date: _parseDateTime(json["date"]),
    isBooking: _parseInt(json["is_booking"]),
    time: _parseDateTime(json["time"]),
    estimatedTime: json.containsKey("estimated_time") ? json["estimated_time"] : null,
    gender: json.containsKey("gender") ? json["gender"] : null,
    status: _parseString(json["status"]),
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
    totalPackages: _parseInt(json["total_packages"]),
    skillName: _parseString(json["skill_name"]),
    categoryName: _parseString(json["category_name"]),
    rating: json.containsKey("rating") ? json["rating"] : null,
    isBidding: json.containsKey("is_bidding") ? json["is_bidding"] == true : null,
    taskPackages: (json["task_packages"] is List) ? List<TaskPackage>.from((json["task_packages"] as List).map((x) => TaskPackage.fromJson(Map<String, dynamic>.from(x ?? {})))) : [],
    allAddons: (json["all_addons"] is List) ? List<AllAddon>.from((json["all_addons"] as List).map((x) => AllAddon.fromJson(Map<String, dynamic>.from(x ?? {})))) : [],
    client: json["client"] == null ? null : Client.fromJson(Map<String, dynamic>.from(json["client"])),
    taskMedia: (json["task_media"] is List) ? List<dynamic>.from(json["task_media"]) : [],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "category_id": categoryId,
    "package_id": packageId,
    "name": name,
    "description": description,
    "city": city,
    "address": address,
    "media": media,
    "budget": budget,
    "date": date == null ? null : "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "is_booking": isBooking,
    "time": time?.toIso8601String(),
    "estimated_time": estimatedTime,
    "gender": gender,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "total_packages": totalPackages,
    "skill_name": skillName,
    "category_name": categoryName,
    "rating": rating,
    "is_bidding": isBidding,
    "task_packages": List<dynamic>.from(taskPackages.map((x) => x.toJson())),
    "all_addons": List<dynamic>.from(allAddons.map((x) => x.toJson())),
    "client": client?.toJson(),
    "task_media": List<dynamic>.from(taskMedia.map((x) => x)),
  };
}

class AllAddon {
  int? id;
  int? addonId;
  String? name;
  int? quantity;
  int? amount;
  DateTime? createdAt;
  DateTime? updatedAt;

  AllAddon({this.id, this.addonId, this.name, this.quantity, this.amount, this.createdAt, this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic> json) =>
      AllAddon(id: _parseInt(json["id"]), addonId: _parseInt(json["addon_id"]), name: _parseString(json["name"]), quantity: _parseInt(json["quantity"]), amount: _parseInt(json["amount"]), createdAt: _parseDateTime(json["created_at"]), updatedAt: _parseDateTime(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "addon_id": addonId, "name": name, "quantity": quantity, "amount": amount, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}

class Client {
  int? id;
  String? name;
  String? username;
  String? email;
  String? phone;
  DateTime? emailVerifiedAt;
  String? city;
  String? media;
  String? fcmToken;
  String? role;
  String? language;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? technicianId;

  Client({this.id, this.name, this.username, this.email, this.phone, this.emailVerifiedAt, this.city, this.media, this.fcmToken, this.role, this.language, this.createdAt, this.updatedAt, this.technicianId});

  factory Client.fromJson(Map<String, dynamic> json) => Client(
    id: _parseInt(json["id"]),
    name: _parseString(json["name"]),
    username: _parseString(json["username"]),
    email: _parseString(json["email"]),
    phone: _parseString(json["phone"]),
    emailVerifiedAt: _parseDateTime(json["email_verified_at"]),
    city: _parseString(json["city"]),
    media: _parseString(json["media"]),
    fcmToken: _parseString(json["fcm_token"]),
    role: _parseString(json["role"]),
    language: _parseString(json["language"]),
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
    technicianId: _parseString(json["technician_id"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "username": username,
    "email": email,
    "phone": phone,
    "email_verified_at": emailVerifiedAt?.toIso8601String(),
    "city": city,
    "media": media,
    "fcm_token": fcmToken,
    "role": role,
    "language": language,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "technician_id": technicianId,
  };
}

class TaskPackage {
  int? id;
  int? categoryId;
  String? name;
  String? description;
  int? price;
  DateTime? createdAt;
  DateTime? updatedAt;

  TaskPackage({this.id, this.categoryId, this.name, this.description, this.price, this.createdAt, this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic> json) =>
      TaskPackage(id: _parseInt(json["id"]), categoryId: _parseInt(json["category_id"]), name: _parseString(json["name"]), description: _parseString(json["description"]), price: _parseInt(json["price"]), createdAt: _parseDateTime(json["created_at"]), updatedAt: _parseDateTime(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "category_id": categoryId, "name": name, "description": description, "price": price, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}
