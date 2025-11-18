import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/controllers/utills/snackbar.dart';
import 'package:handy_bee_app/models/categories_model.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/broadcast_screen.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:intl/intl.dart';

class BookCleaningScreen extends StatefulWidget {
  int index;
  String categoryId;
  String? technicianId;
  bool? isRehire;
  BookCleaningScreen({super.key, required this.index, required this.categoryId, this.technicianId, this.isRehire = false});

  @override
  State<BookCleaningScreen> createState() => _BookCleaningScreenState();
}

class _BookCleaningScreenState extends State<BookCleaningScreen> {
  String? selectedCity;
  AllPackage? selectedPacakge;

  /// key = addOn.id, value = qty
  var selectedAddOnsQty = <int, int>{}.obs;

  String? selectedHours = "1";
  String? dbTime;
  String? formattedForDb;
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();
  final TextEditingController timeCtrl = TextEditingController();
  final TextEditingController voucherCodeController = TextEditingController();
  final TextEditingController jobNameController = TextEditingController();

  AuthContollers authContollers = Get.find();
  GlobalKey<FormState> globalKey = GlobalKey();

  List<Map<String, dynamic>>? addonListData;

  int get basePrice {
    final amount = selectedPacakge?.price?.toInt() ?? 0;
    final hours = int.tryParse(selectedHours ?? '0') ?? 0;
    return amount * hours;
  }

  int get addOnTotal {
    int total = 0;
    final addons = authContollers.categoriesData.value?.data[widget.index].allAddons ?? [];
    for (var addon in addons) {
      final qty = selectedAddOnsQty[addon.id] ?? 0;
      total += (addon.amount.toInt() ?? 0) * qty;
    }
    return total;
  }

  @override
  void initState() {
    selectedPacakge = authContollers.categoriesData.value?.data[widget.index].allPackages[0];

    callMethod();
    super.initState();
  }

  callMethod() async {
    authContollers.voucherDetailsData.value = null;
    // await authContollers.jobDetailsController(id: widget.id);
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          color: AppColors.blueColor,
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                  child: Row(
                    children: [
                      Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                      Expanded(
                        child: Center(
                          child: FittedBox(
                            child: Text(
                              "booking_screen".tr,
                              style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                      ),
                      Expanded(child: SizedBox()),
                    ],
                  ),
                ),

                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Checkout
                          Text("checkout".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                          const SizedBox(height: 12),
                          CustomField(
                            text: "enter_job_title".tr,
                            controller: jobNameController,
                            validator: (value) {
                              if (value?.isEmpty ?? true) {
                                return "Please Enter Job title";
                              }
                              return null;
                            },
                          ),

                          CustomDropdown<AllPackage>(
                            label: "",
                            hint: "Pacakge",
                            items: authContollers.categoriesData.value!.data[widget.index].allPackages,
                            value: selectedPacakge,
                            onChanged: (val) {
                              setState(() => selectedPacakge = val);
                              print(selectedPacakge?.price);
                            },
                            labelBuilder: (item) => "${item.name}  \$${item.price.toInt()}",
                          ),
                          CustomDropdown<String>(label: "", hint: "select_city".tr, items: ["Karachi", "Lahore", "Islamabad"], value: selectedCity, onChanged: (val) => setState(() => selectedCity = val), labelBuilder: (item) => item),
                          const SizedBox(height: 12),

                          /// Address
                          CustomField(validator: (value) => value!.isEmpty ? "Please enter address" : null, color: AppColors.greyColor.withOpacity(0.15), controller: addressCtrl, text: "address".tr),
                          const SizedBox(height: 12),

                          /// Date
                          CustomField(
                            validator: (value) => value!.isEmpty ? "Please choose date" : null,
                            color: AppColors.greyColor.withOpacity(0.15),
                            controller: dateCtrl,
                            isSuffixIcon: true,
                            text: "date".tr,
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                DateTime? picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2100));
                                if (picked != null) {
                                  dateCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
                                }
                              },
                              child: const Icon(Icons.calendar_today, color: Colors.grey),
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// Time
                          CustomField(
                            validator: (value) => value!.isEmpty ? "Please choose time" : null,
                            color: AppColors.greyColor.withOpacity(0.15),
                            controller: timeCtrl,
                            text: "time".tr,
                            isSuffixIcon: true,
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                if (dateCtrl.text.isEmpty) {
                                  showErrorSnackbar("Please select a date first");
                                  return;
                                }
                                TimeOfDay? picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                                if (picked != null) {
                                  DateTime date = DateTime.parse(dateCtrl.text);
                                  final selectedTime = DateTime(date.year, date.month, date.day, picked.hour, picked.minute);

                                  dbTime = "${DateFormat('yyyy-MM-dd').format(date)} ${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
                                  timeCtrl.text = picked.format(context);
                                }
                              },
                              child: const Icon(Icons.access_time, color: Colors.grey),
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// Add-ons
                          Text("add_ons".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16)),
                          const SizedBox(height: 12),
                          Obx(
                            () => Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: (authContollers.categoriesData.value?.data[widget.index].allAddons ?? []).map((addOn) {
                                final qty = selectedAddOnsQty[addOn.id] ?? 0;

                                return Container(
                                  width: size.width,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 2))],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(addOn.name, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 14)),
                                          const SizedBox(height: 6),
                                          Text("Rs. ${addOn.amount}", style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16, color: Colors.blue.shade800)),
                                        ],
                                      ),
                                      Container(
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.grey.shade200),
                                        child: Row(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                if (qty > 0) {
                                                  selectedAddOnsQty[addOn.id] = qty - 1;

                                                  selectedAddOnsQty.refresh();

                                                  addonListData = selectedAddOnsQty.entries.map((e) => {"id": e.key, "quantity": e.value}).toList();

                                                  print(addonListData);
                                                }
                                              },
                                              child: Container(
                                                width: 30,
                                                height: 30,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade400,
                                                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), topLeft: Radius.circular(20)),
                                                ),
                                                child: const Text("-", style: TextStyle(color: Colors.white, fontSize: 18)),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 12),
                                              child: Text("$qty", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                selectedAddOnsQty[addOn.id] = qty + 1;
                                                selectedAddOnsQty.refresh();
                                                addonListData = selectedAddOnsQty.entries.map((e) => {"id": e.key, "quantity": e.value}).toList();

                                                print(addonListData);
                                              },
                                              child: Container(
                                                width: 30,
                                                height: 30,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.blue,
                                                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(20), topRight: Radius.circular(20)),
                                                ),

                                                child: const Text("+", style: TextStyle(color: Colors.white, fontSize: 18)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 12),

                          /// Voucher
                          Text("apply_voucher_code".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: CustomField(text: "enter_code".tr, controller: voucherCodeController),
                              ),
                              SizedBox(width: size.width * 0.03),
                              Expanded(
                                child: Obx(() {
                                  return CustomButton(
                                    isLoading: authContollers.voucherDetailsIsLoading.value,
                                    name: 'apply'.tr,
                                    textColor: Colors.white,
                                    onTap: () async {
                                      if (voucherCodeController.text.isEmpty) {
                                        showErrorSnackbar("Please enter voucher code");
                                      } else {
                                        await authContollers.voucherDetailsController(code: voucherCodeController.text, amount: (basePrice + addOnTotal).toString());
                                      }
                                    },
                                  );
                                }),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          /// Summary
                          Text("summary".tr, style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16)),
                          const SizedBox(height: 10),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("basic_cleaning".tr), Text("Rs. $basePrice")]),
                          Obx(() => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("add_ons".tr), Text("Rs. $addOnTotal")])),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("eta".tr), Text("$selectedHours hours ")]),
                          Obx(() {
                            return authContollers.voucherDetailsData.value?.success ?? false ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("discount".tr), Text("${authContollers.voucherDetailsData.value?.discount ?? "0"}")]) : const SizedBox();
                          }),

                          const Divider(),
                          Obx(
                            () => Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("total".tr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                Text(
                                  "Rs. ${basePrice + addOnTotal - (authContollers.voucherDetailsData.value?.discount ?? 0)}",
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primaryColor),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          /// Confirm Button
                          Obx(() {
                            return CustomButton(
                              isLoading: authContollers.bookJobIsLoading.value,
                              name: "confirm_booking".tr,
                              color: AppColors.primaryColor,
                              textColor: Colors.white,
                              onTap: () async {
                                if (globalKey.currentState?.validate() ?? true) {
                                  // Prepare addons for API
                                  final addOnsForApi = selectedAddOnsQty.entries.where((e) => e.value > 0).map((e) => {"id": e.key.toString(), "qty": e.value.toString()}).toList();

                                  await authContollers
                                      .bookJobController(
                                        technicianId: widget.technicianId ?? "",
                                        name: jobNameController.text,
                                        categoryId: widget.categoryId,
                                        address: addressCtrl.text,
                                        city: selectedCity ?? "",
                                        date: dateCtrl.text,
                                        startTime: dbTime ?? "",
                                        addOns: addonListData!,
                                        vourcherCode: voucherCodeController.text,
                                        budget: "",
                                        description: '',
                                        media: [],
                                        estimatedTime: '',
                                        gender: '',
                                        isBooking: true,
                                        packageId: selectedPacakge?.id.toString() ?? "",
                                      )
                                      .then((value) {
                                        if (value == true) {
                                          if (widget.isRehire!) {
                                            Get.offAll(() => BottomNavScreen());
                                          } else {
                                            Get.off(() => BroadCastScreen());
                                          }
                                        }
                                      });
                                }
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
