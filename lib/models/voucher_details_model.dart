import 'dart:convert';

VoucherDetailsModel voucherDetailsModelFromJson(String str) => VoucherDetailsModel.fromJson(json.decode(str));

String voucherDetailsModelToJson(VoucherDetailsModel data) => json.encode(data.toJson());

class VoucherDetailsModel {
  final bool? success;
  final String? message;
  final dynamic? discount;

  VoucherDetailsModel({this.success, this.message, this.discount});

  factory VoucherDetailsModel.fromJson(Map<String, dynamic> json) => VoucherDetailsModel(success: json["success"] as bool?, message: json["message"] as String?, discount: json["discount"] ?? 0);

  Map<String, dynamic> toJson() => {"success": success, "message": message, "discount": discount};
}
