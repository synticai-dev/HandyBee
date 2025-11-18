// To parse this JSON data, do
//
//     final technicianProfileModel = technicianProfileModelFromJson(jsonString);

import 'dart:convert';

TechnicianProfileModel technicianProfileModelFromJson(String str) => TechnicianProfileModel.fromJson(json.decode(str));

String technicianProfileModelToJson(TechnicianProfileModel data) => json.encode(data.toJson());

T? _asNullable<T>(dynamic v) => v is T ? v : (v == null ? null : v as T?);

int _toInt(dynamic v, [int defaultValue = 0]) {
  if (v == null) return defaultValue;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? defaultValue;
  return defaultValue;
}

double _toDouble(dynamic v, [double defaultValue = 0.0]) {
  if (v == null) return defaultValue;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? defaultValue;
  return defaultValue;
}

String _toString(dynamic v, [String defaultValue = ""]) {
  if (v == null) return defaultValue;
  if (v is String) return v;
  return v.toString();
}

DateTime? _toDateTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is String && v.isNotEmpty) {
    try {
      return DateTime.parse(v);
    } catch (_) {
      return null;
    }
  }
  return null;
}

List<T> _toList<T>(dynamic v, T Function(dynamic) mapper) {
  if (v == null) return <T>[];
  if (v is List) return v.map<T>((e) => mapper(e)).toList();
  return <T>[];
}

class TechnicianProfileModel {
  bool success;
  Data? data;
  List<Review> reviews;

  TechnicianProfileModel({required this.success, this.data, required this.reviews});

  factory TechnicianProfileModel.fromJson(Map<String, dynamic> json) => TechnicianProfileModel(success: json["success"] == true, data: json["data"] != null ? Data.fromJson(json["data"]) : null, reviews: _toList<Review>(json["reviews"], (x) => Review.fromJson(x)));

  Map<String, dynamic> toJson() => {"success": success, "data": data?.toJson(), "reviews": List<dynamic>.from(reviews.map((x) => x.toJson()))};
}

class Data {
  Technician? technician;
  int totalJobs;
  double avgRating;

  Data({this.technician, required this.totalJobs, required this.avgRating});

  factory Data.fromJson(Map<String, dynamic> json) => Data(technician: json["technician"] != null ? Technician.fromJson(json["technician"]) : null, totalJobs: _toInt(json["total_jobs"], 0), avgRating: _toDouble(json["avg_rating"], 0.0));

  Map<String, dynamic> toJson() => {"technician": technician?.toJson(), "total_jobs": totalJobs, "avg_rating": avgRating};
}

class Technician {
  String? language;
  String? username;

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
  String? rating;
  int? totalJobs;
  String? categoryName;

  String? chatId;

  Technician({
    this.username,

    this.chatId,
    this.language,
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
  });

  factory Technician.fromJson(Map<String, dynamic> json) => Technician(
    username: json['user_name'] == null ? null : json['user_name'].toString(),

    language: json["language"] == null ? null : _toString(json["language"]),

    chatId: json["chat_id"] == null ? null : _toString(json["chat_id"]),
    id: json["id"] == null ? null : _toInt(json["id"]),
    userId: json["user_id"] == null ? null : _toInt(json["user_id"]),
    skillId: json["skill_id"] == null ? null : _toInt(json["skill_id"]),
    categoryId: json["category_id"] == null ? null : _toInt(json["category_id"]),
    name: json["name"] == null ? null : _toString(json["name"]),
    address: json["address"] == null ? null : _toString(json["address"]),
    phone: json["phone"] == null ? null : _toString(json["phone"]),
    reportMedia: json["report_media"] == null ? null : _toString(json["report_media"]),
    certificateMedia: json["certificate_media"] == null ? null : _toString(json["certificate_media"]),
    profileMedia: json["profile_media"] == null ? null : _toString(json["profile_media"]),
    status: json["status"] == null ? null : _toString(json["status"]),
    isOnline: json["is_online"] == null ? null : _toInt(json["is_online"]),
    remarks: json["remarks"] == null ? null : _toString(json["remarks"]),
    description: json["description"] == null ? null : _toString(json["description"]),
    createdAt: _toDateTime(json["created_at"]),
    updatedAt: _toDateTime(json["updated_at"]),
    rating: json["rating"] == null ? null : _toString(json["rating"]),
    totalJobs: json["total_jobs"] == null ? null : _toInt(json["total_jobs"]),
    categoryName: json["category_name"] == null ? null : _toString(json["category_name"]),
  );

  Map<String, dynamic> toJson() => {
    "user_name": username,

    "chat_id": chatId,
    "language": language,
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
  };
}

class Review {
  int? id;
  int? taskId;
  int? technicianId;
  double amount;
  double discountAmount;
  double totalAmount;
  double rating;
  dynamic reviews;
  String? description;
  dynamic workStatus;
  dynamic media;
  String? status;
  String? transactionStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<dynamic> addons;
  String? userName;
  String? userMedia;
  List<AcceptTaskMedia> acceptTaskMedia;

  Review({
    this.id,
    this.taskId,
    this.technicianId,
    required this.amount,
    required this.discountAmount,
    required this.totalAmount,
    required this.rating,
    this.reviews,
    this.description,
    this.workStatus,
    this.media,
    this.status,
    this.transactionStatus,
    this.createdAt,
    this.updatedAt,
    required this.addons,
    this.userName,
    this.userMedia,
    required this.acceptTaskMedia,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json["id"] == null ? null : _toInt(json["id"]),
    taskId: json["task_id"] == null ? null : _toInt(json["task_id"]),
    technicianId: json["technician_id"] == null ? null : _toInt(json["technician_id"]),
    amount: _toDouble(json["amount"], 0.0),
    discountAmount: _toDouble(json["discount_amount"], 0.0),
    totalAmount: _toDouble(json["total_amount"], 0.0),
    rating: _toDouble(json["rating"], 0.0),
    reviews: json.containsKey("reviews") ? json["reviews"] : null,
    description: json["description"] == null ? null : _toString(json["description"]),
    workStatus: json.containsKey("work_status") ? json["work_status"] : null,
    media: json.containsKey("media") ? json["media"] : null,
    status: json["status"] == null ? null : _toString(json["status"]),
    transactionStatus: json["transaction_status"] == null ? null : _toString(json["transaction_status"]),
    createdAt: _toDateTime(json["created_at"]),
    updatedAt: _toDateTime(json["updated_at"]),
    addons: json["addons"] != null && json["addons"] is List ? List<dynamic>.from(json["addons"]) : <dynamic>[],
    userName: json["user_name"] == null ? null : _toString(json["user_name"]),
    userMedia: json["user_media"] == null ? null : _toString(json["user_media"]),
    acceptTaskMedia: _toList<AcceptTaskMedia>(json["accept_task_media"], (x) => AcceptTaskMedia.fromJson(x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "task_id": taskId,
    "technician_id": technicianId,
    "amount": amount,
    "discount_amount": discountAmount,
    "total_amount": totalAmount,
    "rating": rating,
    "reviews": reviews,
    "description": description,
    "work_status": workStatus,
    "media": media,
    "status": status,
    "transaction_status": transactionStatus,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "addons": List<dynamic>.from(addons.map((x) => x)),
    "user_name": userName,
    "user_media": userMedia,
    "accept_task_media": List<dynamic>.from(acceptTaskMedia.map((x) => x.toJson())),
  };
}

class AcceptTaskMedia {
  int? id;
  int? acceptTaskId;
  String? media;
  DateTime? createdAt;
  DateTime? updatedAt;

  AcceptTaskMedia({this.id, this.acceptTaskId, this.media, this.createdAt, this.updatedAt});

  factory AcceptTaskMedia.fromJson(Map<String, dynamic> json) => AcceptTaskMedia(
    id: json["id"] == null ? null : _toInt(json["id"]),
    acceptTaskId: json["accept_task_id"] == null ? null : _toInt(json["accept_task_id"]),
    media: json["media"] == null ? null : _toString(json["media"]),
    createdAt: _toDateTime(json["created_at"]),
    updatedAt: _toDateTime(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {"id": id, "accept_task_id": acceptTaskId, "media": media, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}
