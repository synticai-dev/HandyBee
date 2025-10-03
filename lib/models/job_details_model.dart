// To parse this JSON data, do
//
//     final jobDetailsModel = jobDetailsModelFromJson(jsonString);

import 'dart:convert';

JobDetailsModel jobDetailsModelFromJson(String str) => JobDetailsModel.fromJson(json.decode(str) as Map<String, dynamic>);

String jobDetailsModelToJson(JobDetailsModel data) => json.encode(data.toJson());

/// ----------------- Helpers (safe parsing) -----------------
int _toInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? 0;
  return 0;
}

double _toDouble(dynamic v) {
  if (v == null) return 0.0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) {
    final cleaned = v.replaceAll(',', '');
    return double.tryParse(cleaned) ?? 0.0;
  }
  return 0.0;
}

String _toString(dynamic v) {
  if (v == null) return '';
  return v.toString();
}

DateTime _toDateTime(dynamic v) {
  if (v == null) return DateTime.fromMillisecondsSinceEpoch(0);
  if (v is DateTime) return v;
  if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
  if (v is String) {
    final parsed = DateTime.tryParse(v);
    if (parsed != null) return parsed;
    // Try parse common ISO-like partials
    try {
      final dateOnly = v.split(' ').first;
      final p2 = DateTime.tryParse(dateOnly);
      if (p2 != null) return p2;
    } catch (_) {}
  }
  return DateTime.fromMillisecondsSinceEpoch(0);
}

String _formatDateYMD(DateTime d) => "${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

/// ----------------- Models -----------------
class JobDetailsModel {
  final bool success;
  final Task task;

  JobDetailsModel({required this.success, required this.task});

  factory JobDetailsModel.fromJson(Map<String, dynamic> json) => JobDetailsModel(success: json['success'] == true || json['success'] == 1 || json['success'] == '1', task: json['task'] is Map<String, dynamic> ? Task.fromJson(json['task'] as Map<String, dynamic>) : Task.empty());

  Map<String, dynamic> toJson() => {"success": success, "task": task.toJson()};
}

class Task {
  final int id;
  final int userId;
  final int categoryId;
  final int packageId;
  final String description;
  final String city;
  final String address;
  final String media;
  final double budget;
  final DateTime date;
  final DateTime time;
  final dynamic workStatus;
  final String status;
  final int isBooking;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int totalPackages;
  final String skillName;
  final String categoryName;
  final int rating;
  final List<TaskPackage> taskPackages;
  final List<AllAddon> allAddons;
  final Client client;

  Task({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.packageId,
    required this.description,
    required this.city,
    required this.address,
    required this.media,
    required this.budget,
    required this.date,
    required this.time,
    required this.workStatus,
    required this.status,
    required this.isBooking,
    required this.createdAt,
    required this.updatedAt,
    required this.totalPackages,
    required this.skillName,
    required this.categoryName,
    required this.rating,
    required this.taskPackages,
    required this.allAddons,
    required this.client,
  });

  /// Empty factory to avoid nulls when `task` missing
  factory Task.empty() => Task(
    id: 0,
    userId: 0,
    categoryId: 0,
    packageId: 0,
    description: '',
    city: '',
    address: '',
    media: '',
    budget: 0.0,
    date: DateTime.fromMillisecondsSinceEpoch(0),
    time: DateTime.fromMillisecondsSinceEpoch(0),
    workStatus: null,
    status: '',
    isBooking: 0,
    createdAt: DateTime.fromMillisecondsSinceEpoch(0),
    updatedAt: DateTime.fromMillisecondsSinceEpoch(0),
    totalPackages: 0,
    skillName: '',
    categoryName: '',
    rating: 0,
    taskPackages: const [],
    allAddons: const [],
    client: Client.empty(),
  );

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: _toInt(json["id"]),
    userId: _toInt(json["user_id"]),
    categoryId: _toInt(json["category_id"]),
    packageId: _toInt(json["package_id"]),
    description: _toString(json["description"]),
    city: _toString(json["city"]),
    address: _toString(json["address"]),
    media: _toString(json["media"]),
    budget: _toDouble(json["budget"]),
    date: _toDateTime(json["date"]),
    time: _toDateTime(json["time"]),
    workStatus: json["work_status"],
    status: _toString(json["status"]),
    isBooking: _toInt(json["is_booking"]),
    createdAt: _toDateTime(json["created_at"]),
    updatedAt: _toDateTime(json["updated_at"]),
    totalPackages: _toInt(json["total_packages"]),
    skillName: _toString(json["skill_name"]),
    categoryName: _toString(json["category_name"]),
    rating: _toInt(json["rating"]),
    taskPackages: (json["task_packages"] is List) ? List<TaskPackage>.from((json["task_packages"] as List).map((x) => TaskPackage.fromJson(x as Map<String, dynamic>))) : [],
    allAddons: (json["all_addons"] is List) ? List<AllAddon>.from((json["all_addons"] as List).map((x) => AllAddon.fromJson(x as Map<String, dynamic>))) : [],
    client: json["client"] is Map<String, dynamic> ? Client.fromJson(json["client"] as Map<String, dynamic>) : Client.empty(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "category_id": categoryId,
    "package_id": packageId,
    "description": description,
    "city": city,
    "address": address,
    "media": media,
    "budget": budget,
    "date": _formatDateYMD(date),
    "time": time.toIso8601String(),
    "work_status": workStatus,
    "status": status,
    "is_booking": isBooking,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "total_packages": totalPackages,
    "skill_name": skillName,
    "category_name": categoryName,
    "rating": rating,
    "task_packages": List<dynamic>.from(taskPackages.map((x) => x.toJson())),
    "all_addons": List<dynamic>.from(allAddons.map((x) => x.toJson())),
    "client": client.toJson(),
  };
}

class AllAddon {
  final int id;
  final int addonId;
  final String name;
  final int quantity;
  final double amount;
  final DateTime createdAt;
  final DateTime updatedAt;

  AllAddon({required this.id, required this.addonId, required this.name, required this.quantity, required this.amount, required this.createdAt, required this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic> json) =>
      AllAddon(id: _toInt(json["id"]), addonId: _toInt(json["addon_id"]), name: _toString(json["name"]), quantity: _toInt(json["quantity"]), amount: _toDouble(json["amount"]), createdAt: _toDateTime(json["created_at"]), updatedAt: _toDateTime(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "addon_id": addonId, "name": name, "quantity": quantity, "amount": amount, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}

class Client {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final DateTime? emailVerifiedAt;
  final String city;
  final String media;
  final String fcmToken;
  final String role;
  final String language;
  final DateTime createdAt;
  final DateTime updatedAt;

  Client({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.emailVerifiedAt,
    required this.city,
    required this.media,
    required this.fcmToken,
    required this.role,
    required this.language,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Client.empty() => Client(id: 0, name: '', username: '', email: '', phone: '', emailVerifiedAt: null, city: '', media: '', fcmToken: '', role: '', language: '', createdAt: DateTime.fromMillisecondsSinceEpoch(0), updatedAt: DateTime.fromMillisecondsSinceEpoch(0));

  factory Client.fromJson(Map<String, dynamic> json) => Client(
    id: _toInt(json["id"]),
    name: _toString(json["name"]),
    username: _toString(json["username"]),
    email: _toString(json["email"]),
    phone: _toString(json["phone"]),
    emailVerifiedAt: json["email_verified_at"] == null ? null : _toDateTime(json["email_verified_at"]),
    city: _toString(json["city"]),
    media: _toString(json["media"]),
    fcmToken: _toString(json["fcm_token"]),
    role: _toString(json["role"]),
    language: _toString(json["language"]),
    createdAt: _toDateTime(json["created_at"]),
    updatedAt: _toDateTime(json["updated_at"]),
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
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class TaskPackage {
  final int id;
  final int categoryId;
  final String name;
  final String description;
  final int price;
  final DateTime createdAt;
  final DateTime updatedAt;

  TaskPackage({required this.id, required this.categoryId, required this.name, required this.description, required this.price, required this.createdAt, required this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic> json) =>
      TaskPackage(id: _toInt(json["id"]), categoryId: _toInt(json["category_id"]), name: _toString(json["name"]), description: _toString(json["description"]), price: _toInt(json["price"]), createdAt: _toDateTime(json["created_at"]), updatedAt: _toDateTime(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "category_id": categoryId, "name": name, "description": description, "price": price, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}
