// To parse this JSON data, do
//
//     final categoriesModel = categoriesModelFromJson(jsonString);

import 'dart:convert';

CategoriesModel categoriesModelFromJson(String str) => CategoriesModel.fromJson(json.decode(str) as Map<String, dynamic>);

String categoriesModelToJson(CategoriesModel data) => json.encode(data.toJson());

class CategoriesModel {
  bool success;
  String message;
  List<Datum> data;
  List<BannerModel> banner;

  CategoriesModel({required this.success, required this.message, required this.data, required this.banner});

  factory CategoriesModel.fromJson(Map<String, dynamic> json) => CategoriesModel(
    success: json['success'] ?? false,
    message: json['message'] ?? '',
    data: (json['data'] as List<dynamic>?)?.map((e) => Datum.fromJson(e as Map<String, dynamic>)).toList() ?? <Datum>[],
    banner: (json['banner'] as List<dynamic>?)?.map((e) => BannerModel.fromJson(e as Map<String, dynamic>)).toList() ?? <BannerModel>[],
  );

  Map<String, dynamic> toJson() => {'success': success, 'message': message, 'data': List<dynamic>.from(data.map((x) => x.toJson())), 'banner': List<BannerModel>.from(data.map((x) => x.toJson()))};
}

/// Renamed to BannerModel to avoid conflict with Flutter's Banner widget.
class BannerModel {
  int id;
  String name;
  String description;
  String code;
  String discountType;
  int discountValue;
  DateTime startDate;
  DateTime? endDate;
  int? usersLimit;
  int? totalUsers;
  int amountLimit;
  int minSpend;
  Status status;
  DateTime createdAt;
  DateTime updatedAt;

  BannerModel({
    required this.id,
    required this.name,
    required this.description,
    required this.code,
    required this.discountType,
    required this.discountValue,
    required this.startDate,
    this.endDate,
    this.usersLimit,
    this.totalUsers,
    required this.amountLimit,
    required this.minSpend,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
    id: json['id'] is int ? json['id'] as int : int.parse('${json['id'] ?? 0}'),
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    code: json['code'] ?? '',
    discountType: json['discount_type'] ?? '',
    discountValue: json['discount_value'] is int ? json['discount_value'] as int : int.tryParse('${json['discount_value'] ?? 0}') ?? 0,
    startDate: DateTime.parse(json['start_date'] as String),
    endDate: json['end_date'] != null && (json['end_date'] as String).isNotEmpty ? DateTime.tryParse(json['end_date'] as String) : null,
    usersLimit: json['users_limit'] is int ? json['users_limit'] as int : (json['users_limit'] != null ? int.tryParse('${json['users_limit']}') : null),
    totalUsers: json['total_users'] is int ? json['total_users'] as int : (json['total_users'] != null ? int.tryParse('${json['total_users']}') : null),
    amountLimit: json['amount_limit'] is int ? json['amount_limit'] as int : int.tryParse('${json['amount_limit'] ?? 0}') ?? 0,
    minSpend: json['min_spend'] is int ? json['min_spend'] as int : int.tryParse('${json['min_spend'] ?? 0}') ?? 0,
    status: statusValues.map[(json['status'] as String).toLowerCase()] ?? Status.inactive,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'code': code,
    'discount_type': discountType,
    'discount_value': discountValue,
    'start_date': startDate.toIso8601String(),
    'end_date': endDate?.toIso8601String(),
    'users_limit': usersLimit,
    'total_users': totalUsers,
    'amount_limit': amountLimit,
    'min_spend': minSpend,
    'status': statusValues.reverse[status],
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };
}

enum Status { active, inactive }

final statusValues = EnumValues<Status>({'active': Status.active, 'inactive': Status.inactive});

class Datum {
  int id;
  String name;
  String description;
  String icon;
  DateTime createdAt;
  DateTime updatedAt;
  List<AllAddon> allAddons;
  List<AllPackage> allPackages;

  Datum({required this.id, required this.name, required this.description, required this.icon, required this.createdAt, required this.updatedAt, required this.allAddons, required this.allPackages});

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json['id'] is int ? json['id'] as int : int.parse('${json['id'] ?? 0}'),
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    icon: json['icon'] ?? '',
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
    allAddons: (json['all_addons'] as List<dynamic>?)?.map((e) => AllAddon.fromJson(e as Map<String, dynamic>)).toList() ?? <AllAddon>[],
    allPackages: (json['all_packages'] as List<dynamic>?)?.map((e) => AllPackage.fromJson(e as Map<String, dynamic>)).toList() ?? <AllPackage>[],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'icon': icon,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'all_addons': List<dynamic>.from(allAddons.map((x) => x.toJson())),
    'all_packages': List<dynamic>.from(allPackages.map((x) => x.toJson())),
  };
}

/// Renamed enum to AddonType to avoid conflict with Dart's Type.
enum AddonType { fixed, unit }

final addonTypeValues = EnumValues<AddonType>({'fixed': AddonType.fixed, 'unit': AddonType.unit});

class AllAddon {
  int id;
  int categoryId;
  String name;
  String description;
  Status status;
  AddonType type;
  double amount;
  DateTime createdAt;
  DateTime updatedAt;

  AllAddon({required this.id, required this.categoryId, required this.name, required this.description, required this.status, required this.type, required this.amount, required this.createdAt, required this.updatedAt});

  factory AllAddon.fromJson(Map<String, dynamic> json) => AllAddon(
    id: json['id'] is int ? json['id'] as int : int.parse('${json['id'] ?? 0}'),
    categoryId: json['category_id'] is int ? json['category_id'] as int : int.parse('${json['category_id'] ?? 0}'),
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    status: statusValues.map[(json['status'] as String).toLowerCase()] ?? Status.inactive,
    type: addonTypeValues.map[(json['type'] as String).toLowerCase()] ?? AddonType.fixed,
    amount: (json['amount'] != null) ? (json['amount'] as num).toDouble() : 0.0,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );

  Map<String, dynamic> toJson() => {'id': id, 'category_id': categoryId, 'name': name, 'description': description, 'status': statusValues.reverse[status], 'type': addonTypeValues.reverse[type], 'amount': amount, 'created_at': createdAt.toIso8601String(), 'updated_at': updatedAt.toIso8601String()};
}

class AllPackage {
  int id;
  int categoryId;
  String name;
  String description;
  double price;
  DateTime createdAt;
  DateTime updatedAt;

  AllPackage({required this.id, required this.categoryId, required this.name, required this.description, required this.price, required this.createdAt, required this.updatedAt});

  factory AllPackage.fromJson(Map<String, dynamic> json) => AllPackage(
    id: json['id'] is int ? json['id'] as int : int.parse('${json['id'] ?? 0}'),
    categoryId: json['category_id'] is int ? json['category_id'] as int : int.parse('${json['category_id'] ?? 0}'),
    name: json['name'] ?? '',
    description: json['description'] ?? '',
    price: (json['price'] != null) ? (json['price'] as num).toDouble() : 0.0,
    createdAt: DateTime.parse(json['created_at'] as String),
    updatedAt: DateTime.parse(json['updated_at'] as String),
  );

  Map<String, dynamic> toJson() => {'id': id, 'category_id': categoryId, 'name': name, 'description': description, 'price': price, 'created_at': createdAt.toIso8601String(), 'updated_at': updatedAt.toIso8601String()};
}

/// Generic helper to map between String <-> Enum
class EnumValues<T> {
  final Map<String, T> map;
  late final Map<T, String> reverseMap;

  EnumValues(this.map) {
    reverseMap = map.map((k, v) => MapEntry(v, k));
  }

  Map<T, String> get reverse => reverseMap;
}
