import 'dart:convert';

GetChatContactsModel getChatContactsModelFromJson(String str) => GetChatContactsModel.fromJson(json.decode(str));

String getChatContactsModelToJson(GetChatContactsModel data) => json.encode(data.toJson());

class GetChatContactsModel {
  bool success;
  String message;
  List<Datum> data;

  GetChatContactsModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GetChatContactsModel.fromJson(Map<String, dynamic> json) => GetChatContactsModel(
        success: json["success"] ?? false,
        message: json["message"] ?? '',
        data: json["data"] != null ? List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))) : [],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  int id;
  int user1Id;
  int user2Id;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? lastMessageTime;
  ChatUser? chatUser;
  LatestMessageClass? latestMessage;
  List<LatestMessageClass> messages;

  Datum({
    required this.id,
    required this.user1Id,
    required this.user2Id,
    this.createdAt,
    this.updatedAt,
    this.lastMessageTime,
    this.chatUser,
    this.latestMessage,
    required this.messages,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"] ?? 0,
        user1Id: json["user1_id"] ?? 0,
        user2Id: json["user2_id"] ?? 0,
        createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
        updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
        lastMessageTime: json["last_message_time"] != null ? DateTime.tryParse(json["last_message_time"]) : null,
        chatUser: json["chat_user"] != null ? ChatUser.fromJson(json["chat_user"]) : null,
        latestMessage: json["latest_message"] != null ? LatestMessageClass.fromJson(json["latest_message"]) : null,
        messages: json["messages"] != null ? List<LatestMessageClass>.from(json["messages"].map((x) => LatestMessageClass.fromJson(x))) : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user1_id": user1Id,
        "user2_id": user2Id,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "last_message_time": lastMessageTime?.toIso8601String(),
        "chat_user": chatUser?.toJson(),
        "latest_message": latestMessage?.toJson(),
        "messages": List<dynamic>.from(messages.map((x) => x.toJson())),
      };
}

class ChatUser {
  int id;
  String name;
  String email;
  dynamic emailVerifiedAt;
  String phoneNumber;
  String gender;
  String city;
  String role;
  String media;
  String bio;
  int verified;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic documentVerified;
  String skillName;
  String categoryName;

  ChatUser({
    required this.id,
    required this.name,
    required this.email,
    this.emailVerifiedAt,
    required this.phoneNumber,
    required this.gender,
    required this.city,
    required this.role,
    required this.media,
    required this.bio,
    required this.verified,
    this.createdAt,
    this.updatedAt,
    this.documentVerified,
    required this.skillName,
    required this.categoryName,
  });

  factory ChatUser.fromJson(Map<String, dynamic> json) => ChatUser(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        email: json["email"] ?? '',
        emailVerifiedAt: json["email_verified_at"],
        phoneNumber: json["phone_number"] ?? '',
        gender: json["gender"] ?? '',
        city: json["city"] ?? '',
        role: json["role"] ?? '',
        media: json["media"] ?? '',
        bio: json["bio"] ?? '',
        verified: json["verified"] ?? 0,
        createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
        updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
        documentVerified: json["document_verified"],
        skillName: json["skill_name"] ?? '',
        categoryName: json["category_name"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "email_verified_at": emailVerifiedAt,
        "phone_number": phoneNumber,
        "gender": gender,
        "city": city,
        "role": role,
        "media": media,
        "bio": bio,
        "verified": verified,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "document_verified": documentVerified,
        "skill_name": skillName,
        "category_name": categoryName,
      };
}

class LatestMessageClass {
  int id;
  int receiverId;
  int chatId;
  String message;
  dynamic media;
  String messageType;
  int isRead;
  DateTime? createdAt;
  DateTime? updatedAt;
  int senderId;

  LatestMessageClass({
    required this.id,
    required this.receiverId,
    required this.chatId,
    required this.message,
    this.media,
    required this.messageType,
    required this.isRead,
    this.createdAt,
    this.updatedAt,
    required this.senderId,
  });

  factory LatestMessageClass.fromJson(Map<String, dynamic> json) => LatestMessageClass(
        id: json["id"] ?? 0,
        receiverId: json["receiver_id"] ?? 0,
        chatId: json["chat_id"] ?? 0,
        message: json["message"] ?? '',
        media: json["media"],
        messageType: json["message_type"] ?? '',
        isRead: json["is_read"] ?? 0,
        createdAt: json["created_at"] != null ? DateTime.tryParse(json["created_at"]) : null,
        updatedAt: json["updated_at"] != null ? DateTime.tryParse(json["updated_at"]) : null,
        senderId: json["sender_id"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "receiver_id": receiverId,
        "chat_id": chatId,
        "message": message,
        "media": media,
        "message_type": messageType,
        "is_read": isRead,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "sender_id": senderId,
      };
}
