// To parse this JSON data, do
//
//     final viewSubmissionModel = viewSubmissionModelFromJson(jsonString);

import 'dart:convert';

ViewSubmissionModel viewSubmissionModelFromJson(String str) => ViewSubmissionModel.fromJson(json.decode(str));

String viewSubmissionModelToJson(ViewSubmissionModel data) => json.encode(data.toJson());

/* ------------------- Helper converters (safe parsing) ------------------- */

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

  // If it's an integer timestamp (seconds or milliseconds)
  if (v is int) {
    final s = v.toString();
    if (s.length == 10) {
      return DateTime.fromMillisecondsSinceEpoch(v * 1000);
    } else {
      // assume milliseconds
      return DateTime.fromMillisecondsSinceEpoch(v);
    }
  }

  // If it's a numeric string (timestamp) or ISO string
  final s = v.toString();
  // try ISO parse first
  final dt = DateTime.tryParse(s);
  if (dt != null) return dt;

  // try int parse (timestamp)
  final asInt = int.tryParse(s);
  if (asInt != null) {
    final si = s.length;
    if (si == 10) return DateTime.fromMillisecondsSinceEpoch(asInt * 1000);
    return DateTime.fromMillisecondsSinceEpoch(asInt);
  }

  return null;
}

/* ----------------------------- Models ---------------------------------- */

class ViewSubmissionModel {
  final bool success;
  final String message;
  final Data? data;

  ViewSubmissionModel({required this.success, required this.message, this.data});

  factory ViewSubmissionModel.fromJson(Map<String, dynamic> json) => ViewSubmissionModel(success: json['success'] == true, message: _toString(json['message']), data: (json['data'] is Map) ? Data.fromJson(json['data']) : null);

  Map<String, dynamic> toJson() => {'success': success, 'message': message, 'data': data?.toJson()};
}

class Data {
  final int id;
  final int taskId;
  final int technicianId;
  final double amount;
  final double discountAmount;
  final double totalAmount;
  final double rating;
  final String status;
  final String reviews;
  final dynamic media; // can be String, List, null, etc.
  final dynamic description; // can be String, Map, null, etc.
  final String transactionStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<Addon> addons;
  final String userName;
  final String workStatus;
  final String userMedia;

  Data({
    this.workStatus = "",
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

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: _toInt(json['id']),
    taskId: _toInt(json['task_id']),
    technicianId: _toInt(json['technician_id']),
    amount: _toDouble(json['amount']),
    discountAmount: _toDouble(json['discount_amount']),
    totalAmount: _toDouble(json['total_amount']),
    rating: _toDouble(json['rating']),
    status: _toString(json['status']),
    reviews: _toString(json['reviews']),

    workStatus: _toString(json['work_status']),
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
    "work_status": workStatus,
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
