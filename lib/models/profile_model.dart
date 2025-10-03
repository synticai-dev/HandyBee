import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
  final bool? success;
  final Data? data;

  ProfileModel({this.success, this.data});

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(success: json["success"] as bool?, data: json["data"] != null ? Data.fromJson(json["data"]) : null);

  Map<String, dynamic> toJson() => {"success": success, "data": data?.toJson()};
}

class Data {
  final int? id;
  final String? name;
  final String? username;
  final String? email;
  final String? phone;
  final DateTime? emailVerifiedAt;
  final String? city;
  final dynamic technicianId;
  final String? media;
  final String? role;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Data({this.id, this.name, this.username, this.email, this.phone, this.emailVerifiedAt, this.city, this.media, this.role, this.createdAt, this.updatedAt, this.technicianId});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"] is int ? json["id"] : int.tryParse("${json["id"]}"),
    name: json["name"] as String?,
    technicianId: json["technician_id"] == null ? "" : json["technician_id"],

    username: json["username"] as String?,
    email: json["email"] as String?,
    phone: json["phone"] as String?,
    emailVerifiedAt: json["email_verified_at"] != null ? DateTime.tryParse(json["email_verified_at"].toString()) : null,
    city: json["city"] as String?,
    media: json["media"] as String?,
    role: json["role"] as String?,
    createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"].toString()) : null,
    updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"].toString()) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "technician_id": technicianId,
    "name": name,
    "username": username,
    "email": email,
    "phone": phone,
    "email_verified_at": emailVerifiedAt?.toIso8601String(),
    "city": city,
    "media": media,
    "role": role,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
