// To parse this JSON data, do
//
//     final getSupportModel = getSupportModelFromJson(jsonString);

import 'dart:convert';

GetSupportModel getSupportModelFromJson(String str) => GetSupportModel.fromJson(json.decode(str));

String getSupportModelToJson(GetSupportModel data) => json.encode(data.toJson());

class GetSupportModel {
  final bool success;
  final String status;
  final List<Chat>? chat;

  GetSupportModel({required this.success, required this.status, this.chat});

  factory GetSupportModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return GetSupportModel(success: false, status: '', chat: []);
    }

    final successValue = json['success'] is bool ? json['success'] as bool : (json['success'].toString().toLowerCase() == 'true');

    return GetSupportModel(success: successValue, status: json['status']?.toString() ?? '', chat: (json['chat'] is List) ? (json['chat'] as List).map((x) => Chat.fromJson(x as Map<String, dynamic>?)).toList() : null);
  }

  Map<String, dynamic> toJson() => {'success': success, 'status': status, 'chat': chat?.map((x) => x.toJson()).toList()};
}

class Chat {
  final int id;
  final int chatId;
  final String sender;
  final String message;
  final String media;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Chat({required this.id, required this.chatId, required this.sender, required this.message, required this.media, this.createdAt, this.updatedAt});

  factory Chat.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Chat(id: 0, chatId: 0, sender: '', message: '', media: '', createdAt: null, updatedAt: null);
    }

    return Chat(id: _parseInt(json['id']), chatId: _parseInt(json['chat_id']), sender: json['sender']?.toString() ?? '', message: json['message']?.toString() ?? '', media: json['media']?.toString() ?? '', createdAt: _parseDate(json['created_at']), updatedAt: _parseDate(json['updated_at']));
  }

  Map<String, dynamic> toJson() => {'id': id, 'chat_id': chatId, 'sender': sender, 'message': message, 'media': media, 'created_at': createdAt?.toIso8601String(), 'updated_at': updatedAt?.toIso8601String()};

  // --- Utility functions ---
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }
}
