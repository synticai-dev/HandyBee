// To parse this JSON data, do
//
//     final jobsListModel = jobsListModelFromJson(jsonString);

import 'dart:convert';

JobsListModel jobsListModelFromJson(String str) => JobsListModel.fromJson(json.decode(str) as Map<String, dynamic>);

String jobsListModelToJson(JobsListModel data) => json.encode(data.toJson());

class JobsListModel {
  final bool success;
  final Data data;

  JobsListModel({required this.success, required this.data});

  factory JobsListModel.fromJson(Map<String, dynamic>? json) {
    json = json ?? <String, dynamic>{};
    // success could be bool or int or string; try to normalize
    final dynamic succ = json['success'];
    bool successValue;
    if (succ is bool) {
      successValue = succ;
    } else if (succ is int) {
      successValue = succ != 0;
    } else if (succ is String) {
      successValue = succ.toLowerCase() == 'true' || succ != '0' && succ.isNotEmpty;
    } else {
      successValue = false;
    }

    return JobsListModel(success: successValue, data: Data.fromJson(json['data'] as Map<String, dynamic>?));
  }

  Map<String, dynamic> toJson() => {'success': success, 'data': data.toJson()};
}

class Data {
  final List<Job> userJobs;
  final List<Job> technicianJobs;

  Data({required this.userJobs, required this.technicianJobs});

  /// Creates an empty Data object (useful as default)
  factory Data.empty() => Data(userJobs: <Job>[], technicianJobs: <Job>[]);

  factory Data.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Data.empty();

    List<Job> parseJobs(dynamic raw) {
      if (raw == null) return <Job>[];
      if (raw is List) {
        return raw
            .map<Job>((e) {
              if (e is Map<String, dynamic>) {
                return Job.fromJson(e);
              } else if (e is String) {
                // if job is a JSON string
                try {
                  final decoded = jsonDecode(e);
                  if (decoded is Map<String, dynamic>) return Job.fromJson(decoded);
                } catch (_) {}
              }
              // fallback to empty Job
              return Job.empty();
            })
            .where((j) => j != null)
            .toList();
      }
      return <Job>[];
    }

    return Data(userJobs: parseJobs(json['user_jobs'] ?? json['userJobs']), technicianJobs: parseJobs(json['technician_jobs'] ?? json['technicianJobs']));
  }

  Map<String, dynamic> toJson() => {'user_jobs': userJobs.map((j) => j.toJson()).toList(), 'technician_jobs': technicianJobs.map((j) => j.toJson()).toList()};
}

class Job {
  final int id;
  final String name;

  Job({required this.id, required this.name});

  /// Creates an "empty" Job (id=0, name empty) used as safe fallback
  factory Job.empty() => Job(id: 0, name: '');

  factory Job.fromJson(Map<String, dynamic>? json) {
    json = json ?? <String, dynamic>{};

    // id might be int, string or null
    final dynamic rawId = json['id'] ?? json['job_id'] ?? json['Id'];
    int idValue = 0;
    if (rawId is int) {
      idValue = rawId;
    } else if (rawId is String) {
      idValue = int.tryParse(rawId) ?? 0;
    } else if (rawId is double) {
      idValue = rawId.toInt();
    }

    // name may be null or non-string
    final dynamic rawName = json['name'] ?? json['title'] ?? '';
    final String nameValue = rawName?.toString() ?? '';

    return Job(id: idValue, name: nameValue);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
