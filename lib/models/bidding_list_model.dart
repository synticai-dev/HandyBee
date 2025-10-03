// Generated null-safe model for Bidding list with robust parsing and safe defaults.
// Replace your previous model file with this. It avoids common `null` type errors
// by providing safe parsing helpers and default values.

import 'dart:convert';

BiddingListModel biddingListModelFromJson(String str) => BiddingListModel.fromJson(json.decode(str) as Map<String, dynamic>);

String biddingListModelToJson(BiddingListModel data) => json.encode(data.toJson());

// -----------------------------
// Helper parsers (safe)
// -----------------------------
int _parseInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v.toString()) ?? 0;
}

double _parseDouble(dynamic v) {
  if (v == null) return 0.0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  return double.tryParse(v.toString()) ?? 0.0;
}

String _parseString(dynamic v) => v == null ? '' : v.toString();

DateTime _parseDateTime(dynamic v) {
  if (v == null) return DateTime.fromMillisecondsSinceEpoch(0);
  if (v is DateTime) return v;
  final s = v.toString();
  return DateTime.tryParse(s) ?? DateTime.fromMillisecondsSinceEpoch(0);
}

// -----------------------------
// Models
// -----------------------------
class BiddingListModel {
  final bool success;
  final List<Bidding> biddings;

  BiddingListModel({required this.success, required this.biddings});

  factory BiddingListModel.fromJson(Map<String, dynamic> json) {
    final bids = <Bidding>[];
    final raw = json['biddings'];
    if (raw is List) {
      for (var e in raw) {
        if (e is Map) {
          bids.add(Bidding.fromJson(Map<String, dynamic>.from(e)));
        }
      }
    }

    return BiddingListModel(success: json['success'] == true, biddings: bids);
  }

  Map<String, dynamic> toJson() => {'success': success, 'biddings': biddings.map((e) => e.toJson()).toList()};
}

class Bidding {
  final int id;
  final int taskId;
  final int technicianId;
  final String description;
  final int budget;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Technicians technicians;

  Bidding({required this.id, required this.taskId, required this.technicianId, required this.description, required this.budget, required this.status, required this.createdAt, required this.updatedAt, required this.technicians});

  factory Bidding.fromJson(Map<String, dynamic> json) => Bidding(
    id: _parseInt(json['id']),
    taskId: _parseInt(json['task_id']),
    technicianId: _parseInt(json['technician_id']),
    description: _parseString(json['description']),
    budget: _parseInt(json['budget']),
    status: _parseString(json['status']),
    createdAt: _parseDateTime(json['created_at']),
    updatedAt: _parseDateTime(json['updated_at']),
    technicians: json['technicians'] is Map ? Technicians.fromJson(Map<String, dynamic>.from(json['technicians'])) : Technicians.empty(),
  );

  Map<String, dynamic> toJson() => {'id': id, 'task_id': taskId, 'technician_id': technicianId, 'description': description, 'budget': budget, 'status': status, 'created_at': createdAt.toIso8601String(), 'updated_at': updatedAt.toIso8601String(), 'technicians': technicians.toJson()};
}

class Technicians {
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
  final DateTime createdAt;
  final DateTime updatedAt;
  final String rating;
  final int totalJobs;
  final String categoryName;

  Technicians({
    required this.id,
    required this.userId,
    required this.skillId,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    required this.reportMedia,
    required this.certificateMedia,
    required this.profileMedia,
    required this.status,
    required this.isOnline,
    required this.remarks,
    required this.createdAt,
    required this.updatedAt,
    required this.rating,
    required this.totalJobs,
    required this.categoryName,
  });

  factory Technicians.fromJson(Map<String, dynamic> json) => Technicians(
    id: _parseInt(json['id']),
    userId: _parseInt(json['user_id']),
    skillId: _parseInt(json['skill_id']),
    categoryId: _parseInt(json['category_id']),
    name: _parseString(json['name']),
    description: _parseString(json['description']),
    address: _parseString(json['address']),
    phone: _parseString(json['phone']),
    reportMedia: _parseString(json['report_media']),
    certificateMedia: _parseString(json['certificate_media']),
    profileMedia: _parseString(json['profile_media']),
    status: _parseString(json['status']),
    isOnline: _parseInt(json['is_online']),
    remarks: _parseString(json['remarks']),
    createdAt: _parseDateTime(json['created_at']),
    updatedAt: _parseDateTime(json['updated_at']),
    rating: _parseString(json['rating']),
    totalJobs: _parseInt(json['total_jobs']),
    categoryName: _parseString(json['category_name']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'skill_id': skillId,
    'category_id': categoryId,
    'name': name,
    'description': description,
    'address': address,
    'phone': phone,
    'report_media': reportMedia,
    'certificate_media': certificateMedia,
    'profile_media': profileMedia,
    'status': status,
    'is_online': isOnline,
    'remarks': remarks,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'rating': rating,
    'total_jobs': totalJobs,
    'category_name': categoryName,
  };

  /// Returns an empty/default technician to avoid null-checks elsewhere.
  factory Technicians.empty() => Technicians(
    id: 0,
    userId: 0,
    skillId: 0,
    categoryId: 0,
    name: '',
    description: '',
    address: '',
    phone: '',
    reportMedia: '',
    certificateMedia: '',
    profileMedia: '',
    status: '',
    isOnline: 0,
    remarks: '',
    createdAt: DateTime.fromMillisecondsSinceEpoch(0),
    updatedAt: DateTime.fromMillisecondsSinceEpoch(0),
    rating: '',
    totalJobs: 0,
    categoryName: '',
  );
}
