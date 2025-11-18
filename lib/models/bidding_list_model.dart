// Null-safe and defensive version of your models.

import 'dart:convert';

BiddingListModel biddingListModelFromJson(String str) => BiddingListModel.fromJson(json.decode(str) as Map<String, dynamic>);

String biddingListModelToJson(BiddingListModel data) => json.encode(data.toJson());

class BiddingListModel {
  bool success;
  List<Bidding> biddings;

  BiddingListModel({required this.success, required this.biddings});

  factory BiddingListModel.fromJson(Map<String, dynamic> json) => BiddingListModel(success: json['success'] == null ? false : json['success'] as bool, biddings: (json['biddings'] as List<dynamic>?)?.map((e) => Bidding.fromJson(e as Map<String, dynamic>)).toList() ?? <Bidding>[]);

  Map<String, dynamic> toJson() => {'success': success, 'biddings': biddings.map((e) => e.toJson()).toList()};
}

class Bidding {
  int? id;
  int? taskId;
  int? technicianId;
  String? description;
  String? time;
  dynamic media; // keep dynamic if API sometimes sends String or List
  int? budget;
  String? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  Technicians? technicians;
  List<BidingMedia> bidingMedias;

  Bidding({this.id, this.taskId, this.technicianId, this.description, this.time, this.media, this.budget, this.status, this.createdAt, this.updatedAt, this.technicians, List<BidingMedia>? bidingMedias}) : bidingMedias = bidingMedias ?? <BidingMedia>[];

  factory Bidding.fromJson(Map<String, dynamic> json) => Bidding(
    id: json['id'] is int ? json['id'] as int : (json['id'] != null ? int.tryParse('${json['id']}') : null),
    taskId: json['task_id'] is int ? json['task_id'] as int : (json['task_id'] != null ? int.tryParse('${json['task_id']}') : null),
    technicianId: json['technician_id'] is int ? json['technician_id'] as int : (json['technician_id'] != null ? int.tryParse('${json['technician_id']}') : null),
    description: json['description'] == null ? null : json['description'].toString(),
    time: json['time'] == null ? null : json['time'].toString(),
    media: json.containsKey('media') ? json['media'] : null,
    budget: json['budget'] is int ? json['budget'] as int : (json['budget'] != null ? int.tryParse('${json['budget']}') : null),
    status: json['status'] == null ? null : json['status'].toString(),
    createdAt: json['created_at'] == null ? null : DateTime.tryParse(json['created_at'].toString()),
    updatedAt: json['updated_at'] == null ? null : DateTime.tryParse(json['updated_at'].toString()),
    technicians: json['technicians'] != null && json['technicians'] is Map<String, dynamic> ? Technicians.fromJson(json['technicians'] as Map<String, dynamic>) : null,
    bidingMedias: (json['biding_medias'] as List<dynamic>?)?.map((e) => BidingMedia.fromJson(e as Map<String, dynamic>)).toList() ?? <BidingMedia>[],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'task_id': taskId,
    'technician_id': technicianId,
    'description': description,
    'time': time,
    'media': media,
    'budget': budget,
    'status': status,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'technicians': technicians?.toJson(),
    'biding_medias': bidingMedias.map((e) => e.toJson()).toList(),
  };
}

class BidingMedia {
  int? id;
  int? taskBiddingId;
  String? media;
  DateTime? createdAt;
  DateTime? updatedAt;

  BidingMedia({this.id, this.taskBiddingId, this.media, this.createdAt, this.updatedAt});

  factory BidingMedia.fromJson(Map<String, dynamic> json) => BidingMedia(
    id: json['id'] is int ? json['id'] as int : (json['id'] != null ? int.tryParse('${json['id']}') : null),
    taskBiddingId: json['task_bidding_id'] is int ? json['task_bidding_id'] as int : (json['task_bidding_id'] != null ? int.tryParse('${json['task_bidding_id']}') : null),
    media: json['media'] == null ? null : json['media'].toString(),
    createdAt: json['created_at'] == null ? null : DateTime.tryParse(json['created_at'].toString()),
    updatedAt: json['updated_at'] == null ? null : DateTime.tryParse(json['updated_at'].toString()),
  );

  Map<String, dynamic> toJson() => {'id': id, 'task_bidding_id': taskBiddingId, 'media': media, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};
}

class Technicians {
  int? id;
  String? username;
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

  Technicians({
    this.username,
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

  factory Technicians.fromJson(Map<String, dynamic> json) => Technicians(
    id: json['id'] is int ? json['id'] as int : (json['id'] != null ? int.tryParse('${json['id']}') : null),
    userId: json['user_id'] is int ? json['user_id'] as int : (json['user_id'] != null ? int.tryParse('${json['user_id']}') : null),
    skillId: json['skill_id'] is int ? json['skill_id'] as int : (json['skill_id'] != null ? int.tryParse('${json['skill_id']}') : null),
    categoryId: json['category_id'] is int ? json['category_id'] as int : (json['category_id'] != null ? int.tryParse('${json['category_id']}') : null),
    name: json['name'] == null ? null : json['name'].toString(),

    username: json['user_name'] == null ? null : json['user_name'].toString(),

    address: json['address'] == null ? null : json['address'].toString(),
    phone: json['phone'] == null ? null : json['phone'].toString(),
    reportMedia: json['report_media'] == null ? null : json['report_media'].toString(),
    certificateMedia: json['certificate_media'] == null ? null : json['certificate_media'].toString(),
    profileMedia: json['profile_media'] == null ? null : json['profile_media'].toString(),
    status: json['status'] == null ? null : json['status'].toString(),
    isOnline: json['is_online'] is int ? json['is_online'] as int : (json['is_online'] != null ? int.tryParse('${json['is_online']}') : null),
    remarks: json['remarks'] == null ? null : json['remarks'].toString(),
    description: json['description'] == null ? null : json['description'].toString(),
    createdAt: json['created_at'] == null ? null : DateTime.tryParse(json['created_at'].toString()),
    updatedAt: json['updated_at'] == null ? null : DateTime.tryParse(json['updated_at'].toString()),
    rating: json['rating'] is int ? json['rating'] as int : (json['rating'] != null ? int.tryParse('${json['rating']}') : null),
    totalJobs: json['total_jobs'] is int ? json['total_jobs'] as int : (json['total_jobs'] != null ? int.tryParse('${json['total_jobs']}') : null),
    categoryName: json['category_name'] == null ? null : json['category_name'].toString(),
    language: json['language'] == null ? null : json['language'].toString(),
    chatId: json.containsKey('chat_id') ? json['chat_id'] : null,
  );

  Map<String, dynamic> toJson() => {
    "user_name": username,
    'id': id,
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
    'description': description,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'rating': rating,
    'total_jobs': totalJobs,
    'category_name': categoryName,
    'language': language,
    'chat_id': chatId,
  };
}
