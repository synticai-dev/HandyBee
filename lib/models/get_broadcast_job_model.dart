import 'dart:convert';

GetBroadcastJobModel? getBroadcastJobModelFromJson(String str) => GetBroadcastJobModel.fromJson(json.decode(str));

String getBroadcastJobModelToJson(GetBroadcastJobModel? data) => json.encode(data?.toJson());

class GetBroadcastJobModel {
  bool? success;
  Data? data;
  String? message;

  GetBroadcastJobModel({this.success, this.data, this.message});

  factory GetBroadcastJobModel.fromJson(Map<String, dynamic>? json) => GetBroadcastJobModel(success: json?["success"], data: json?["data"] != null ? Data.fromJson(json?["data"]) : null, message: json?["message"]);

  Map<String, dynamic> toJson() => {"success": success, "data": data?.toJson(), "message": message};
}

class Data {
  int? id;
  int? userId;
  int? categoryId;
  int? packageId;
  String? name;
  dynamic description;
  String? city;
  String? address;
  dynamic media;
  dynamic budget;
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
  List<TaskPackage>? taskPackages;
  List<AllAddon>? allAddons;
  Client? client;
  List<dynamic>? taskMedia;

  Data({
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
    this.taskPackages,
    this.allAddons,
    this.client,
    this.taskMedia,
  });

  factory Data.fromJson(Map<String, dynamic>? json) => Data(
    id: json?["id"],
    userId: json?["user_id"],
    categoryId: json?["category_id"],
    packageId: json?["package_id"],
    name: json?["name"],
    description: json?["description"],
    city: json?["city"],
    address: json?["address"],
    media: json?["media"],
    budget: json?["budget"],
    date: json?["date"] != null ? DateTime.tryParse(json?["date"]) : null,
    isBooking: json?["is_booking"],
    time: json?["time"] != null ? DateTime.tryParse(json?["time"]) : null,
    estimatedTime: json?["estimated_time"],
    gender: json?["gender"],
    status: json?["status"],
    createdAt: json?["created_at"] != null ? DateTime.tryParse(json?["created_at"]) : null,
    updatedAt: json?["updated_at"] != null ? DateTime.tryParse(json?["updated_at"]) : null,
    totalPackages: json?["total_packages"],
    skillName: json?["skill_name"],
    categoryName: json?["category_name"],
    rating: json?["rating"],
    isBidding: json?["is_bidding"],
    taskPackages: json?["task_packages"] != null ? List<TaskPackage>.from(json?["task_packages"].map((x) => TaskPackage.fromJson(x))) : null,
    allAddons: json?["all_addons"] != null ? List<AllAddon>.from(json?["all_addons"].map((x) => AllAddon.fromJson(x))) : null,
    client: json?["client"] != null ? Client.fromJson(json?["client"]) : null,
    taskMedia: json?["task_media"] != null ? List<dynamic>.from(json?["task_media"].map((x) => x)) : null,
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
    "date": date?.toIso8601String(),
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
    "task_packages": taskPackages?.map((x) => x.toJson()).toList() ?? <dynamic>[],
    "all_addons": allAddons?.map((x) => x.toJson()).toList() ?? <dynamic>[],
    "client": client?.toJson(),
    "task_media": taskMedia ?? <dynamic>[],
  };
}

class AllAddon {
  int? id;
  int? addonId;
  String? name;
  int? quantity;
  dynamic amount;
  DateTime? createdAt;
  DateTime? updatedAt;

  AllAddon({this.id, this.addonId, this.name, this.quantity, this.amount, this.createdAt, this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic>? json) => AllAddon(
    id: json?["id"],
    addonId: json?["addon_id"],
    name: json?["name"],
    quantity: json?["quantity"],
    amount: json?["amount"],
    createdAt: json?["created_at"] != null ? DateTime.tryParse(json?["created_at"]) : null,
    updatedAt: json?["updated_at"] != null ? DateTime.tryParse(json?["updated_at"]) : null,
  );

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

  factory Client.fromJson(Map<String, dynamic>? json) => Client(
    id: json?["id"],
    name: json?["name"],
    username: json?["username"],
    email: json?["email"],
    phone: json?["phone"],
    emailVerifiedAt: json?["email_verified_at"] != null ? DateTime.tryParse(json?["email_verified_at"]) : null,
    city: json?["city"],
    media: json?["media"],
    fcmToken: json?["fcm_token"],
    role: json?["role"],
    language: json?["language"],
    createdAt: json?["created_at"] != null ? DateTime.tryParse(json?["created_at"]) : null,
    updatedAt: json?["updated_at"] != null ? DateTime.tryParse(json?["updated_at"]) : null,
    technicianId: json?["technician_id"],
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
  dynamic? price;
  DateTime? createdAt;
  DateTime? updatedAt;

  TaskPackage({this.id, this.categoryId, this.name, this.description, this.price, this.createdAt, this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic>? json) => TaskPackage(
    id: json?["id"],
    categoryId: json?["category_id"],
    name: json?["name"],
    description: json?["description"],
    price: json?["price"],
    createdAt: json?["created_at"] != null ? DateTime.tryParse(json?["created_at"]) : null,
    updatedAt: json?["updated_at"] != null ? DateTime.tryParse(json?["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {"id": id, "category_id": categoryId, "name": name, "description": description, "price": price, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}
