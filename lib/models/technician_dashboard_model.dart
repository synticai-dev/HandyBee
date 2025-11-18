import 'dart:convert';

TechnicianDashBoardModel technicianDashBoardModelFromJson(String str) => TechnicianDashBoardModel.fromJson(json.decode(str));

String technicianDashBoardModelToJson(TechnicianDashBoardModel data) => json.encode(data.toJson());

class TechnicianDashBoardModel {
  bool success;
  Data data;

  TechnicianDashBoardModel({required this.success, required this.data});

  factory TechnicianDashBoardModel.fromJson(Map<String, dynamic> json) => TechnicianDashBoardModel(success: json["success"] ?? false, data: Data.fromJson(json["data"] ?? {}));

  Map<String, dynamic> toJson() => {"success": success, "data": data.toJson()};
}

class Data {
  Technician technician;
  int jobsCompleted;
  double earnings;
  List<ActiveJob> activeJobs;
  List<ActiveJob> suggestions;

  List<ActiveJob> completedJobs;

  Data({required this.technician, required this.jobsCompleted, required this.earnings, required this.activeJobs, required this.suggestions, required this.completedJobs});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    completedJobs: (json["completed_jobs"] as List? ?? []).map((x) => ActiveJob.fromJson(x)).toList(),
    technician: Technician.fromJson(json["technician"] ?? {}),
    jobsCompleted: _parseInt(json["jobs_completed"]),
    earnings: _parseDouble(json["earnings"]),
    activeJobs: (json["active_jobs"] as List? ?? []).map((x) => ActiveJob.fromJson(x)).toList(),
    suggestions: (json["suggestions"] as List? ?? []).map((x) => ActiveJob.fromJson(x)).toList(),
  );

  Map<String, dynamic> toJson() => {"technician": technician.toJson(), "jobs_completed": jobsCompleted, "earnings": earnings, "active_jobs": activeJobs.map((x) => x.toJson()).toList(), "suggestions": suggestions.map((x) => x.toJson()).toList(), "completed_jobs": completedJobs};
}

class ActiveJob {
  String name;
  bool isbidding;
  int id;
  int userId;
  int categoryId;
  int packageId;
  String description;
  String city;
  String address;
  String media;
  double budget;
  DateTime date;
  DateTime time;
  String workStatus;
  String status;
  int isBooking;
  DateTime createdAt;
  DateTime updatedAt;
  int totalPackages;
  String skillName;
  String categoryName;
  int rating;
  List<TaskPackage> taskPackages;
  List<AllAddon> allAddons;
  Client client;

  ActiveJob({
    required this.isbidding,

    required this.name,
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

  factory ActiveJob.fromJson(Map<String, dynamic> json) => ActiveJob(
    id: _parseInt(json["id"]),
    isbidding: json["is_bidding"],
    userId: _parseInt(json["user_id"]),
    categoryId: _parseInt(json["category_id"]),
    packageId: _parseInt(json["package_id"]),
    description: _parseString(json["description"]),
    city: _parseString(json["city"]),

    name: _parseString(json["name"]),
    address: _parseString(json["address"]),
    media: _parseString(json["media"]),
    budget: _parseDouble(json["budget"]),
    date: _parseDateTime(json["date"]),
    time: _parseDateTime(json["time"]),
    workStatus: _parseString(json["work_status"]),
    status: _parseString(json["status"]),
    isBooking: _parseInt(json["is_booking"]),
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
    totalPackages: _parseInt(json["total_packages"]),
    skillName: _parseString(json["skill_name"]),
    categoryName: _parseString(json["category_name"]),
    rating: _parseInt(json["rating"]),
    taskPackages: (json["task_packages"] as List? ?? []).map((x) => TaskPackage.fromJson(x)).toList(),
    allAddons: (json["all_addons"] as List? ?? []).map((x) => AllAddon.fromJson(x)).toList(),
    client: Client.fromJson(json["client"] ?? {}),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "id": id,
    "is_bidding": isbidding,
    "user_id": userId,
    "category_id": categoryId,
    "package_id": packageId,
    "description": description,
    "city": city,
    "address": address,
    "media": media,
    "budget": budget,
    "date": date.toIso8601String(),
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
  DateTime createdAt;
  DateTime updatedAt;

  AllAddon({required this.id, required this.addonId, required this.name, required this.quantity, required this.amount, required this.createdAt, required this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic> json) =>
      AllAddon(id: _parseInt(json["id"]), addonId: _parseInt(json["addon_id"]), name: _parseString(json["name"]), quantity: _parseInt(json["quantity"]), amount: _parseDouble(json["amount"]), createdAt: _parseDateTime(json["created_at"]), updatedAt: _parseDateTime(json["updated_at"]));

  Map<String, dynamic> toJson() => {"id": id, "addon_id": addonId, "name": name, "quantity": quantity, "amount": amount, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}

class Client {
  int id;
  String name;
  String username;
  String email;
  String phone;
  DateTime emailVerifiedAt;
  String city;
  String media;
  String fcmToken;
  String role;
  String language;
  DateTime createdAt;
  DateTime updatedAt;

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
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "username": username,
    "email": email,
    "phone": phone,
    "email_verified_at": emailVerifiedAt.toIso8601String(),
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
  int id;
  int categoryId;
  String name;
  String description;
  double price;
  DateTime createdAt;
  DateTime updatedAt;

  TaskPackage({required this.id, required this.categoryId, required this.name, required this.description, required this.price, required this.createdAt, required this.updatedAt});

  factory TaskPackage.fromJson(Map<String, dynamic> json) => TaskPackage(
    id: _parseInt(json["id"]),
    categoryId: _parseInt(json["category_id"]),
    name: _parseString(json["name"]),
    description: _parseString(json["description"]),
    price: _parseDouble(json["price"]),
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {"id": id, "category_id": categoryId, "name": name, "description": description, "price": price, "created_at": createdAt.toIso8601String(), "updated_at": updatedAt.toIso8601String()};
}

class Technician {
  int id;
  String? username;

  int userId;
  int skillId;
  int categoryId;
  String name;
  String description;
  String address;
  String phone;
  String reportMedia;
  String certificateMedia;
  String profileMedia;
  String status;
  int isOnline;
  String remarks;
  DateTime createdAt;
  DateTime updatedAt;
  String rating;
  int totalJobs;
  String categoryName;

  Technician({
    this.username,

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

  factory Technician.fromJson(Map<String, dynamic> json) => Technician(
    username: json['user_name'] == null ? null : json['user_name'].toString(),

    id: _parseInt(json["id"]),
    userId: _parseInt(json["user_id"]),
    skillId: _parseInt(json["skill_id"]),
    categoryId: _parseInt(json["category_id"]),
    name: _parseString(json["name"]),
    description: _parseString(json["description"]),
    address: _parseString(json["address"]),
    phone: _parseString(json["phone"]),
    reportMedia: _parseString(json["report_media"]),
    certificateMedia: _parseString(json["certificate_media"]),
    profileMedia: _parseString(json["profile_media"]),
    status: _parseString(json["status"]),
    isOnline: _parseInt(json["is_online"]),
    remarks: _parseString(json["remarks"]),
    createdAt: _parseDateTime(json["created_at"]),
    updatedAt: _parseDateTime(json["updated_at"]),
    rating: _parseString(json["rating"]),
    totalJobs: _parseInt(json["total_jobs"]),
    categoryName: _parseString(json["category_name"]),
  );

  Map<String, dynamic> toJson() => {
    "user_name": username,

    "id": id,
    "user_id": userId,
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
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "rating": rating,
    "total_jobs": totalJobs,
    "category_name": categoryName,
  };
}

// ----------------- SAFE PARSERS -----------------
int _parseInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

double _parseDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is double) return value;
  if (value is int) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

String _parseString(dynamic value) {
  if (value == null) return "";
  return value.toString();
}

DateTime _parseDateTime(dynamic value) {
  if (value == null || value.toString().isEmpty) return DateTime.now();
  try {
    return DateTime.parse(value.toString());
  } catch (e) {
    return DateTime.now();
  }
}
