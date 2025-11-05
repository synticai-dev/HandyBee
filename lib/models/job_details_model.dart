// Robust null-safe JobDetailsModel
// To parse this JSON data, do
//
//     final jobDetailsModel = JobDetailsModel.fromJson(jsonString);

import 'dart:convert';

JobDetailsModel jobDetailsModelFromJson(String str) => JobDetailsModel.fromJson(json.decode(str) as Map<String, dynamic>);

String jobDetailsModelToJson(JobDetailsModel data) => json.encode(data.toJson());

T? _cast<T>(dynamic v) {
  if (v == null) return null;
  if (v is T) return v;
  return null;
}

int? _parseInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v);
  return null;
}

double? _parseDouble(dynamic v) {
  if (v == null) return null;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v);
  return null;
}

DateTime? _parseDateTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  if (v is String && v.isNotEmpty) {
    try {
      return DateTime.parse(v);
    } catch (_) {
      // Try parsing date-only formats like "yyyy-MM-dd"
      try {
        return DateTime.parse(v + "T00:00:00");
      } catch (_) {
        return null;
      }
    }
  }
  return null;
}

class JobDetailsModel {
  final bool? success;
  final Task? task;

  JobDetailsModel({this.success, this.task});

  factory JobDetailsModel.fromJson(Map<String, dynamic>? json) => JobDetailsModel(success: _cast<bool>(json?['success']) ?? false, task: json?['task'] == null ? null : Task.fromJson((json!['task'] as Map<String, dynamic>)));

  Map<String, dynamic> toJson() => {'success': success, 'task': task?.toJson()};
}

class Task {
  final int? id;
  final int? userId;
  final int? categoryId;
  final int? packageId;
  final String? description;
  final String? name;

  final String? city;
  final String? address;
  final dynamic media; // keep dynamic if media can be list/string/object
  final int? budget;
  final DateTime? date;
  final int? isBooking;
  final DateTime? time;
  final String? status;
  final String? estimatedTime;
  final String? gender;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? totalPackages;
  final String? skillName;
  final String? categoryName;
  final int? rating;
  final bool? isBidding;
  final List<TaskPackage> taskPackages;
  final List<AllAddon> allAddons;
  final Client? client;
  final List<TaskMedia> taskMedia;

  Task({
    this.name,
    this.id,
    this.userId,
    this.categoryId,
    this.packageId,
    this.description,
    this.city,
    this.address,
    this.media,
    this.budget,
    this.date,
    this.isBooking,
    this.time,
    this.status,
    this.estimatedTime,
    this.gender,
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
    List<TaskMedia>? taskMedia,
  }) : taskPackages = taskPackages ?? [],
       allAddons = allAddons ?? [],
       taskMedia = taskMedia ?? [];

  factory Task.fromJson(Map<String, dynamic>? json) => Task(
    id: _parseInt(json?['id']),
    userId: _parseInt(json?['user_id']),
    categoryId: _parseInt(json?['category_id']),
    packageId: _parseInt(json?['package_id']),
    description: _cast<String>(json?['description']) ?? '',
    city: _cast<String>(json?['city']) ?? '',

    name: _cast<String>(json?['name']) ?? '',
    address: _cast<String>(json?['address']) ?? '',
    media: json?['media'],
    budget: _parseInt(json?['budget']),
    date: _parseDateTime(json?['date']),
    isBooking: _parseInt(json?['is_booking']),
    time: _parseDateTime(json?['time']),
    status: _cast<String>(json?['status']) ?? '',
    estimatedTime: _cast<String>(json?['estimated_time']) ?? '',
    gender: _cast<String>(json?['gender']) ?? '',
    createdAt: _parseDateTime(json?['created_at']),
    updatedAt: _parseDateTime(json?['updated_at']),
    totalPackages: _parseInt(json?['total_packages']),
    skillName: _cast<String>(json?['skill_name']) ?? '',
    categoryName: _cast<String>(json?['category_name']) ?? '',
    rating: _parseInt(json?['rating']) ?? 0,
    isBidding: _cast<bool>(json?['is_bidding']) ?? false,
    taskPackages: (json?['task_packages'] is Iterable) ? (json!['task_packages'] as Iterable).map((e) => TaskPackage.fromJson((e as Map<String, dynamic>))).toList() : [],
    allAddons: (json?['all_addons'] is Iterable) ? (json!['all_addons'] as Iterable).map((e) => AllAddon.fromJson((e as Map<String, dynamic>))).toList() : [],
    client: json?['client'] == null ? null : Client.fromJson((json!['client'] as Map<String, dynamic>)),
    taskMedia: (json?['task_media'] is Iterable) ? (json!['task_media'] as Iterable).map((e) => TaskMedia.fromJson((e as Map<String, dynamic>))).toList() : [],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    'id': id,
    'user_id': userId,
    'category_id': categoryId,
    'package_id': packageId,
    'description': description,
    'city': city,
    'address': address,
    'media': media,
    'budget': budget,
    'date': date?.toIso8601String(),
    'is_booking': isBooking,
    'time': time?.toIso8601String(),
    'status': status,
    'estimated_time': estimatedTime,
    'gender': gender,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'total_packages': totalPackages,
    'skill_name': skillName,
    'category_name': categoryName,
    'rating': rating,
    'is_bidding': isBidding,
    'task_packages': taskPackages.map((e) => e.toJson()).toList(),
    'all_addons': allAddons.map((e) => e.toJson()).toList(),
    'client': client?.toJson(),
    'task_media': taskMedia.map((e) => e.toJson()).toList(),
  };
}

class AllAddon {
  final int? id;
  final int? addonId;
  final String? name;
  final int? quantity;
  final double? amount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  AllAddon({this.id, this.addonId, this.name, this.quantity, this.amount, this.createdAt, this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic>? json) => AllAddon(
    id: _parseInt(json?['id']),
    addonId: _parseInt(json?['addon_id']),
    name: _cast<String>(json?['name']) ?? '',
    quantity: _parseInt(json?['quantity']) ?? 0,
    amount: _parseDouble(json?['amount']) ?? 0.0,
    createdAt: _parseDateTime(json?['created_at']),
    updatedAt: _parseDateTime(json?['updated_at']),
  );

  Map<String, dynamic> toJson() => {'id': id, 'addon_id': addonId, 'name': name, 'quantity': quantity, 'amount': amount, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};
}

class Client {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final String? phone;
  final DateTime? emailVerifiedAt;
  final String? city;
  final String? media;
  final String? fcmToken;
  final String? role;
  final String? language;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? technicianId;

  Client({this.id, this.name, this.username, this.email, this.phone, this.emailVerifiedAt, this.city, this.media, this.fcmToken, this.role, this.language, this.createdAt, this.updatedAt, this.technicianId});

  factory Client.fromJson(Map<String, dynamic>? json) => Client(
    id: _parseInt(json?['id']),
    name: _cast<String>(json?['name']) ?? '',
    username: _cast<String>(json?['username']) ?? '',
    email: _cast<String>(json?['email']) ?? '',
    phone: _cast<String>(json?['phone']) ?? '',
    emailVerifiedAt: _parseDateTime(json?['email_verified_at']),
    city: _cast<String>(json?['city']) ?? '',
    media: _cast<String>(json?['media']) ?? '',
    fcmToken: _cast<String>(json?['fcm_token']) ?? '',
    role: _cast<String>(json?['role']) ?? '',
    language: _cast<String>(json?['language']) ?? '',
    createdAt: _parseDateTime(json?['created_at']),
    updatedAt: _parseDateTime(json?['updated_at']),
    technicianId: _cast<String>(json?['technician_id']) ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'username': username,
    'email': email,
    'phone': phone,
    'email_verified_at': emailVerifiedAt?.toIso8601String(),
    'city': city,
    'media': media,
    'fcm_token': fcmToken,
    'role': role,
    'language': language,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'technician_id': technicianId,
  };
}

class TaskMedia {
  final int? id;
  final int? taskId;
  final String? media;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TaskMedia({this.id, this.taskId, this.media, this.createdAt, this.updatedAt});

  factory TaskMedia.fromJson(Map<String, dynamic>? json) => TaskMedia(id: _parseInt(json?['id']), taskId: _parseInt(json?['task_id']), media: _cast<String>(json?['media']) ?? '', createdAt: _parseDateTime(json?['created_at']), updatedAt: _parseDateTime(json?['updated_at']));

  Map<String, dynamic> toJson() => {'id': id, 'task_id': taskId, 'media': media, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};
}

class TaskPackage {
  final int? id;
  final int? categoryId;
  final String? name;
  final String? description;
  final int? price;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TaskPackage({this.id, this.categoryId, this.name, this.description, this.price, this.createdAt, this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic>? json) => TaskPackage(
    id: _parseInt(json?['id']),
    categoryId: _parseInt(json?['category_id']),
    name: _cast<String>(json?['name']) ?? '',
    description: _cast<String>(json?['description']) ?? '',
    price: _parseInt(json?['price']) ?? 0,
    createdAt: _parseDateTime(json?['created_at']),
    updatedAt: _parseDateTime(json?['updated_at']),
  );

  Map<String, dynamic> toJson() => {'id': id, 'category_id': categoryId, 'name': name, 'description': description, 'price': price, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};
}
