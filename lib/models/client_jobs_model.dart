import 'dart:convert';

ClientJobsModel clientJobsModelFromJson(String str) => ClientJobsModel.fromJson(json.decode(str));

String clientJobsModelToJson(ClientJobsModel data) => json.encode(data.toJson());

class ClientJobsModel {
  bool success;
  String message;
  List<Job> activeJobs;
  List<Job> completedJobs;
  List<Technician> technicians;

  ClientJobsModel({required this.success, required this.message, required this.activeJobs, required this.completedJobs, required this.technicians});

  factory ClientJobsModel.fromJson(Map<String, dynamic> json) => ClientJobsModel(
    success: json["success"] ?? false,
    message: json["message"] ?? "",
    activeJobs: (json["active_jobs"] as List? ?? []).map((x) => Job.fromJson(x)).toList(),
    completedJobs: (json["completed_jobs"] as List? ?? []).map((x) => Job.fromJson(x)).toList(),
    technicians: (json["technicians"] as List? ?? []).map((x) => Technician.fromJson(x)).toList(),
  );

  Map<String, dynamic> toJson() => {"success": success, "message": message, "active_jobs": activeJobs.map((x) => x.toJson()).toList(), "completed_jobs": completedJobs.map((x) => x.toJson()).toList(), "technicians": technicians.map((x) => x.toJson()).toList()};
}

class Job {
  String name;
  int id;
  int userId;
  int categoryId;
  int packageId;
  String? description;
  String city;
  String address;
  String? media;
  double budget;
  DateTime? date;
  DateTime? time;
  dynamic workStatus;
  String status;
  int isBooking;
  DateTime? createdAt;
  DateTime? updatedAt;
  int totalPackages;
  String skillName;
  String categoryName;
  dynamic rating;
  List<TaskPackage> taskPackages;
  List<AllAddon> allAddons;
  Client client;

  Job({
    required this.id,

    required this.name,
    required this.userId,
    required this.categoryId,
    required this.packageId,
    this.description,
    required this.city,
    required this.address,
    this.media,
    required this.budget,
    this.date,
    this.time,
    this.workStatus,
    required this.status,
    required this.isBooking,
    this.createdAt,
    this.updatedAt,
    required this.totalPackages,
    required this.skillName,
    required this.categoryName,
    required this.rating,
    required this.taskPackages,
    required this.allAddons,
    required this.client,
  });

  factory Job.fromJson(Map<String, dynamic> json) => Job(
    id: json["id"] ?? 0,
    userId: json["user_id"] ?? 0,
    categoryId: json["category_id"] ?? 0,
    packageId: json["package_id"] ?? 0,
    description: json["description"],

    name: json["name"] ?? "",
    city: json["city"] ?? "",
    address: json["address"] ?? "",
    media: json["media"],
    budget: (json["budget"] is String) ? double.tryParse(json["budget"]) ?? 0.0 : (json["budget"]?.toDouble() ?? 0.0),
    date: json["date"] != null ? DateTime.tryParse(json["date"]) : null,
    time: json["time"] != null ? DateTime.tryParse(json["time"]) : null,
    workStatus: json["work_status"],
    status: json["status"] ?? "",
    isBooking: json["is_booking"] ?? 0,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
    totalPackages: json["total_packages"] ?? 0,
    skillName: json["skill_name"] ?? "",
    categoryName: json["category_name"] ?? "",
    rating: json["rating"] ?? 0,
    taskPackages: (json["task_packages"] as List? ?? []).map((x) => TaskPackage.fromJson(x)).toList(),
    allAddons: (json["all_addons"] as List? ?? []).map((x) => AllAddon.fromJson(x)).toList(),
    client: Client.fromJson(json["client"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "id": id,
    "user_id": userId,
    "category_id": categoryId,
    "package_id": packageId,
    "description": description,
    "city": city,
    "address": address,
    "media": media,
    "budget": budget,
    "date": date?.toIso8601String(),
    "time": time?.toIso8601String(),
    "work_status": workStatus,
    "status": status,
    "is_booking": isBooking,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "total_packages": totalPackages,
    "skill_name": skillName,
    "category_name": categoryName,
    "rating": rating,
    "task_packages": taskPackages.map((x) => x.toJson()).toList(),
    "all_addons": allAddons.map((x) => x.toJson()).toList(),
    "client": client.toJson(),
  };
}

class AllAddon {
  int id;
  int addonId;
  String name;
  int quantity;
  double amount;
  DateTime? createdAt;
  DateTime? updatedAt;

  AllAddon({required this.id, required this.addonId, required this.name, required this.quantity, required this.amount, this.createdAt, this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic> json) => AllAddon(
    id: json["id"] ?? 0,
    addonId: json["addon_id"] ?? 0,
    name: json["name"] ?? "",
    quantity: json["quantity"] ?? 0,
    amount: (json["amount"] is String) ? double.tryParse(json["amount"]) ?? 0.0 : (json["amount"]?.toDouble() ?? 0.0),
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {"id": id, "addon_id": addonId, "name": name, "quantity": quantity, "amount": amount, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}

class Client {
  int id;
  String name;
  String username;
  String email;
  String phone;
  DateTime? emailVerifiedAt;
  String city;
  String? media;
  String? fcmToken;
  String role;
  String language;
  DateTime? createdAt;
  DateTime? updatedAt;

  Client({required this.id, required this.name, required this.username, required this.email, required this.phone, this.emailVerifiedAt, required this.city, this.media, this.fcmToken, required this.role, required this.language, this.createdAt, this.updatedAt});

  factory Client.fromJson(Map<String, dynamic> json) => Client(
    id: json["id"] ?? 0,
    name: json["name"] ?? "",
    username: json["username"] ?? "",
    email: json["email"] ?? "",
    phone: json["phone"] ?? "",
    emailVerifiedAt: json["email_verified_at"] != null ? DateTime.tryParse(json["email_verified_at"]) : null,
    city: json["city"] ?? "",
    media: json["media"],
    fcmToken: json["fcm_token"],
    role: json["role"] ?? "",
    language: json["language"] ?? "",
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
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
  };
}

class TaskPackage {
  int id;
  int categoryId;
  String name;
  String description;
  double price;
  DateTime? createdAt;
  DateTime? updatedAt;

  TaskPackage({required this.id, required this.categoryId, required this.name, required this.description, required this.price, this.createdAt, this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic> json) => TaskPackage(
    id: json["id"] ?? 0,
    categoryId: json["category_id"] ?? 0,
    name: json["name"] ?? "",
    description: json["description"] ?? "",
    price: (json["price"] is String) ? double.tryParse(json["price"]) ?? 0.0 : (json["price"]?.toDouble() ?? 0.0),
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {"id": id, "category_id": categoryId, "name": name, "description": description, "price": price, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String()};
}

class Technician {
  int id;
  String? username;

  int userId;
  int skillId;
  String categoryName;
  int categoryId;
  String name;
  String description;
  String address;
  String phone;
  String? reportMedia;
  String? certificateMedia;
  String? profileMedia;
  String status;
  int isOnline;
  String? remarks;
  DateTime? createdAt;
  DateTime? updatedAt;
  String rating;
  int totalJobs;

  Technician({
    required this.categoryName,
    required this.id,
    this.username,

    required this.userId,
    required this.skillId,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    this.reportMedia,
    this.certificateMedia,
    this.profileMedia,
    required this.status,
    required this.isOnline,
    this.remarks,
    this.createdAt,
    this.updatedAt,
    required this.rating,
    required this.totalJobs,
  });

  factory Technician.fromJson(Map<String, dynamic> json) => Technician(
    username: json['user_name'] == null ? null : json['user_name'].toString(),

    categoryName: json["category_name"] ?? "",
    id: json["id"] ?? 0,
    userId: json["user_id"] ?? 0,
    skillId: json["skill_id"] ?? 0,
    categoryId: json["category_id"] ?? 0,
    name: json["name"] ?? "",
    description: json["description"] ?? "",
    address: json["address"] ?? "",
    phone: json["phone"] ?? "",
    reportMedia: json["report_media"],
    certificateMedia: json["certificate_media"],
    profileMedia: json["profile_media"],
    status: json["status"] ?? "",
    isOnline: json["is_online"] ?? 0,
    remarks: json["remarks"],
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
    rating: json["rating"]?.toString() ?? "0",
    totalJobs: json["total_jobs"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_name": username,

    "user_id": userId,
    "category_name": categoryName,
    "skill_id": skillId,
    "category_id": categoryId,
    "name": name,
    "description": description,
    "address": address,
    "phone": phone,
    "report_media": reportMedia,
    "certificate_media": certificateMedia,
    "profile_media": profileMedia,
    "status": status,
    "is_online": isOnline,
    "remarks": remarks,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "rating": rating,
    "total_jobs": totalJobs,
  };
}
