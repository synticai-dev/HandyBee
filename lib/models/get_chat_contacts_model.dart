// To parse this JSON data, do
//
//     final getChatContactsModel = getChatContactsModelFromJson(jsonString);

import 'dart:convert';

GetChatContactsModel getChatContactsModelFromJson(String str) => GetChatContactsModel.fromJson(json.decode(str) as Map<String, dynamic>);

String getChatContactsModelToJson(GetChatContactsModel data) => json.encode(data.toJson());

class GetChatContactsModel {
  bool success;
  String message;
  List<Datum> data;

  GetChatContactsModel({required this.success, required this.message, required this.data});

  factory GetChatContactsModel.fromJson(Map<String, dynamic> json) =>
      GetChatContactsModel(success: _toBool(json['success']), message: _toString(json['message']), data: (json['data'] is List) ? List<Datum>.from((json['data'] as List).map((x) => Datum.fromJson(x is Map<String, dynamic> ? x : Map<String, dynamic>.from(x)))) : <Datum>[]);

  Map<String, dynamic> toJson() => {"success": success, "message": message, "data": List<dynamic>.from(data.map((x) => x.toJson()))};
}

class Datum {
  int? id;
  int? user1Id;
  int? user2Id;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime? lastMessageTime;
  ChatUser? chatUser;
  LatestMessage? latestMessage;
  bool? isOnline;

  Datum({this.id, this.user1Id, this.user2Id, this.createdAt, this.updatedAt, this.lastMessageTime, this.chatUser, this.latestMessage, this.isOnline});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: _toInt(json['id']),
    user1Id: _toInt(json['user1_id']),
    user2Id: _toInt(json['user2_id']),
    createdAt: _parseDate(json['created_at']),
    updatedAt: _parseDate(json['updated_at']),
    lastMessageTime: _parseDate(json['last_message_time']),
    chatUser: (json['chat_user'] is Map) ? ChatUser.fromJson(Map<String, dynamic>.from(json['chat_user'] as Map)) : null,
    latestMessage: (json['latest_message'] is Map) ? LatestMessage.fromJson(Map<String, dynamic>.from(json['latest_message'] as Map)) : null,
    isOnline: _toBool(json['is_online']),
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
    "is_online": isOnline,
  };
}

class ChatUser {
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

  ChatUser({this.id, this.name, this.username, this.email, this.phone, this.emailVerifiedAt, this.city, this.media, this.fcmToken, this.role, this.language, this.createdAt, this.updatedAt, this.technicianId});

  factory ChatUser.fromJson(Map<String, dynamic> json) => ChatUser(
    id: _toInt(json['id']),
    name: _toStringOrNull(json['name']),
    username: _toStringOrNull(json['username']),
    email: _toStringOrNull(json['email']),
    phone: _toStringOrNull(json['phone']),
    emailVerifiedAt: _parseDate(json['email_verified_at']),
    city: _toStringOrNull(json['city']),
    media: _toStringOrNull(json['media']),
    fcmToken: _toStringOrNull(json['fcm_token']),
    role: _toStringOrNull(json['role']),
    language: _toStringOrNull(json['language']),
    createdAt: _parseDate(json['created_at']),
    updatedAt: _parseDate(json['updated_at']),
    technicianId: _toStringOrNull(json['technician_id']),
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

class LatestMessage {
  int? id;
  int? receiverId;
  int? senderId;
  int? chatId;
  String? message;
  String? media;
  String? messageType;
  bool? isDelivered;
  int? isRead; // sometimes APIs use 0/1
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isOnline;

  LatestMessage({this.id, this.receiverId, this.senderId, this.chatId, this.message, this.media, this.messageType, this.isDelivered, this.isRead, this.createdAt, this.updatedAt, this.isOnline});

  factory LatestMessage.fromJson(Map<String, dynamic> json) => LatestMessage(
    id: _toInt(json['id']),
    receiverId: _toInt(json['receiver_id']),
    senderId: _toInt(json['sender_id']),
    chatId: _toInt(json['chat_id']),
    message: _toStringOrNull(json['message']),
    media: _toStringOrNull(json['media']),
    messageType: _toStringOrNull(json['message_type']),
    isDelivered: _toBool(json['is_delivered']),
    isRead: _toInt(json['is_read']),
    createdAt: _parseDate(json['created_at']),
    updatedAt: _parseDate(json['updated_at']),
    isOnline: _toBool(json['is_online']),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "receiver_id": receiverId,
    "sender_id": senderId,
    "chat_id": chatId,
    "message": message,
    "media": media,
    "message_type": messageType,
    "is_delivered": isDelivered,
    "is_read": isRead,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "is_online": isOnline,
  };
}

/// ----- Helper parsing utils -----
/// These keep parsing robust for common API inconsistencies
int? _toInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

bool _toBool(dynamic value) {
  if (value == null) return false;
  if (value is bool) return value;
  if (value is int) return value != 0;
  if (value is String) {
    final v = value.toLowerCase().trim();
    if (v == '1' || v == 'true' || v == 'yes') return true;
    if (v == '0' || v == 'false' || v == 'no') return false;
  }
  return false;
}

String _toString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

String? _toStringOrNull(dynamic value) {
  if (value == null) return null;
  final s = value.toString();
  return s.isEmpty ? null : s;
}

DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is int) {
    // maybe epoch millis or seconds: try both
    if (value > 1000000000000) {
      // millis
      return DateTime.fromMillisecondsSinceEpoch(value);
    } else {
      // seconds
      return DateTime.fromMillisecondsSinceEpoch(value * 1000);
    }
  }
  if (value is String) {
    // try parse ISO, if fails, try int parse
    try {
      return DateTime.parse(value);
    } catch (_) {
      final n = int.tryParse(value);
      if (n != null) {
        if (n > 1000000000000) {
          return DateTime.fromMillisecondsSinceEpoch(n);
        } else {
          return DateTime.fromMillisecondsSinceEpoch(n * 1000);
        }
      }
    }
  }
  return null;
}
