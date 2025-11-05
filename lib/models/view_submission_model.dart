import 'dart:convert';

ViewSubmissionModel viewSubmissionModelFromJson(String str) => ViewSubmissionModel.fromJson(json.decode(str));

String viewSubmissionModelToJson(ViewSubmissionModel data) => json.encode(data.toJson());

class ViewSubmissionModel {
  final bool success;
  final String message;
  final Data? data;
  final List<Submission> submission;

  ViewSubmissionModel({required this.success, required this.message, required this.data, required this.submission});

  factory ViewSubmissionModel.fromJson(Map<String, dynamic> json) => ViewSubmissionModel(
    success: json["success"] ?? false,
    message: json["message"] ?? "",
    data: json["data"] != null ? Data.fromJson(json["data"]) : null,
    submission: json["submission"] == null ? [] : List<Submission>.from((json["submission"] as List).map((x) => Submission.fromJson(x)).whereType<Submission>()),
  );

  Map<String, dynamic> toJson() => {"success": success, "message": message, "data": data?.toJson(), "submission": List<dynamic>.from(submission.map((x) => x.toJson()))};
}

class Data {
  final int id;
  final String status;
  final dynamic workStatus;
  final String name;

  Data({required this.id, required this.status, required this.workStatus, required this.name});

  factory Data.fromJson(Map<String, dynamic> json) => Data(name: json["name"]?.toString() ?? "", id: json["id"] is int ? json["id"] : int.tryParse(json["id"]?.toString() ?? "0") ?? 0, status: json["status"]?.toString() ?? "", workStatus: json["work_status"]);

  Map<String, dynamic> toJson() => {"name": name, "id": id, "status": status, "work_status": workStatus};
}

class Submission {
  final int id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String name;
  final String description;
  final List<String> submissionMedia;

  Submission({required this.id, required this.createdAt, required this.updatedAt, required this.name, required this.description, required this.submissionMedia});

  factory Submission.fromJson(Map<String, dynamic> json) => Submission(
    id: json["id"] is int ? json["id"] : int.tryParse(json["id"]?.toString() ?? "0") ?? 0,
    createdAt: _parseDate(json["created_at"]),
    updatedAt: _parseDate(json["updated_at"]),
    name: json["name"]?.toString() ?? "",
    description: json["description"]?.toString() ?? "",
    submissionMedia: json["submission_media"] == null ? [] : List<String>.from((json["submission_media"] as List).map((x) => x?.toString() ?? "").where((x) => x.isNotEmpty)),
  );

  Map<String, dynamic> toJson() => {"id": id, "created_at": createdAt?.toIso8601String(), "updated_at": updatedAt?.toIso8601String(), "name": name, "description": description, "submission_media": submissionMedia};
}

/// Helper method to safely parse DateTime
DateTime? _parseDate(dynamic value) {
  if (value == null) return null;
  try {
    return DateTime.parse(value.toString());
  } catch (_) {
    return null;
  }
}
