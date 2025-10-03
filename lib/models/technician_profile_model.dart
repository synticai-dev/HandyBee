import 'dart:convert';

TechnicianProfileModel technicianProfileModelFromJson(String str) => TechnicianProfileModel.fromJson(json.decode(str));

String technicianProfileModelToJson(TechnicianProfileModel data) => json.encode(data.toJson());

int _toInt(dynamic v, [int fallback = 0]) {
  if (v == null) return fallback;
  if (v is int) return v;
  if (v is double) return v.toInt();
  if (v is String) return int.tryParse(v) ?? fallback;
  return fallback;
}

double _toDouble(dynamic v, [double fallback = 0.0]) {
  if (v == null) return fallback;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? fallback;
  return fallback;
}

String _toString(dynamic v, [String fallback = '']) {
  if (v == null) return fallback;
  if (v is String) return v;
  return v.toString();
}

DateTime? _toDateTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  return DateTime.tryParse(v.toString());
}

/* ----------------------------- Models ---------------------------------- */

class TechnicianProfileModel {
  final bool success;
  final Data? data;
  final List<Review> reviews;

  TechnicianProfileModel({required this.success, this.data, List<Review>? reviews}) : reviews = reviews ?? [];

  factory TechnicianProfileModel.fromJson(Map<String, dynamic> json) =>
      TechnicianProfileModel(success: json['success'] == true, data: json['data'] != null && json['data'] is Map ? Data.fromJson(json['data']) : null, reviews: (json['reviews'] is List) ? List<Review>.from((json['reviews'] as List).map((x) => Review.fromJson(x ?? {}))) : []);

  Map<String, dynamic> toJson() => {'success': success, 'data': data?.toJson(), 'reviews': List<dynamic>.from(reviews.map((x) => x.toJson()))};
}

class Data {
  final Technician? technician;
  final int totalJobs;
  final double avgRating;

  Data({this.technician, this.totalJobs = 0, this.avgRating = 0.0});

  factory Data.fromJson(Map<String, dynamic> json) => Data(technician: (json['technician'] is Map) ? Technician.fromJson(json['technician']) : null, totalJobs: _toInt(json['total_jobs']), avgRating: _toDouble(json['avg_rating']));

  Map<String, dynamic> toJson() => {'technician': technician?.toJson(), 'total_jobs': totalJobs, 'avg_rating': avgRating};
}

class Technician {
  final int id;
  final int userId;
  final int skillId;
  final int categoryId;
  final String name;
  final String description;
  final String address;
  final String phone;
  final String reportMedia;
  final String certificateMedia;
  final String profileMedia;
  final String status;
  final int isOnline;
  final String remarks;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final double rating;

  Technician({
    this.description = "",
    this.id = 0,
    this.userId = 0,
    this.skillId = 0,
    this.categoryId = 0,
    this.name = '',
    this.address = '',
    this.phone = '',
    this.reportMedia = '',
    this.certificateMedia = '',
    this.profileMedia = '',
    this.status = '',
    this.isOnline = 0,
    this.remarks = '',
    this.createdAt,
    this.updatedAt,
    this.rating = 0.0,
  });

  factory Technician.fromJson(Map<String, dynamic> json) => Technician(
    id: _toInt(json['id']),
    userId: _toInt(json['user_id']),
    skillId: _toInt(json['skill_id']),
    categoryId: _toInt(json['category_id']),
    name: _toString(json['name']),

    description: _toString(json['description']),
    address: _toString(json['address']),
    phone: _toString(json['phone']),
    reportMedia: _toString(json['report_media']),
    certificateMedia: _toString(json['certificate_media']),
    profileMedia: _toString(json['profile_media']),
    status: _toString(json['status']),
    isOnline: _toInt(json['is_online']),
    remarks: _toString(json['remarks']),
    createdAt: _toDateTime(json['created_at']),
    updatedAt: _toDateTime(json['updated_at']),
    rating: _toDouble(json['rating']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    "description": description,
    'user_id': userId,
    'skill_id': skillId,
    'category_id': categoryId,
    'name': name,
    'address': address,
    'phone': phone,
    'report_media': reportMedia,
    'certificate_media': certificateMedia,
    'profile_media': profileMedia,
    'status': status,
    'is_online': isOnline,
    'remarks': remarks,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'rating': rating,
  };
}

class Review {
  final int id;
  final int taskId;
  final int technicianId;
  final double amount;
  final double discountAmount;
  final double totalAmount;
  final double rating;
  final String status;
  final String reviews;
  final dynamic media;
  final dynamic description;
  final String transactionStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Addon> addons;
  final String userName;
  final String userMedia;

  Review({
    this.id = 0,
    this.taskId = 0,
    this.technicianId = 0,
    this.amount = 0.0,
    this.discountAmount = 0.0,
    this.totalAmount = 0.0,
    this.rating = 0.0,
    this.status = '',
    this.reviews = '',
    this.media,
    this.description,
    this.transactionStatus = '',
    this.createdAt,
    this.updatedAt,
    List<Addon>? addons,
    this.userName = '',
    this.userMedia = '',
  }) : addons = addons ?? [];

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: _toInt(json['id']),
    taskId: _toInt(json['task_id']),
    technicianId: _toInt(json['technician_id']),
    amount: _toDouble(json['amount']),
    discountAmount: _toDouble(json['discount_amount']),
    totalAmount: _toDouble(json['total_amount']),
    rating: _toDouble(json['rating']),
    status: _toString(json['status']),
    reviews: _toString(json['reviews']),
    media: json['media'],
    description: json['description'],
    transactionStatus: _toString(json['transaction_status']),
    createdAt: _toDateTime(json['created_at']),
    updatedAt: _toDateTime(json['updated_at']),
    addons: (json['addons'] is List) ? List<Addon>.from((json['addons'] as List).map((x) => Addon.fromJson(x ?? {}))) : [],
    userName: _toString(json['user_name']),
    userMedia: _toString(json['user_media']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'task_id': taskId,
    'technician_id': technicianId,
    'amount': amount,
    'discount_amount': discountAmount,
    'total_amount': totalAmount,
    'rating': rating,
    'status': status,
    'reviews': reviews,
    'media': media,
    'description': description,
    'transaction_status': transactionStatus,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'addons': List<dynamic>.from(addons.map((x) => x.toJson())),
    'user_name': userName,
    'user_media': userMedia,
  };
}

class Addon {
  final int id;
  final int categoryId;
  final String name;
  final String description;
  final String status;
  final String type;
  final double amount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Addon({this.id = 0, this.categoryId = 0, this.name = '', this.description = '', this.status = '', this.type = '', this.amount = 0.0, this.createdAt, this.updatedAt});

  factory Addon.fromJson(Map<String, dynamic> json) => Addon(
    id: _toInt(json['id']),
    categoryId: _toInt(json['category_id']),
    name: _toString(json['name']),
    description: _toString(json['description']),
    status: _toString(json['status']),
    type: _toString(json['type']),
    amount: _toDouble(json['amount']),
    createdAt: _toDateTime(json['created_at']),
    updatedAt: _toDateTime(json['updated_at']),
  );

  Map<String, dynamic> toJson() => {'id': id, 'category_id': categoryId, 'name': name, 'description': description, 'status': status, 'type': type, 'amount': amount, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};
}
