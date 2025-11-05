import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';

import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';

class AllTechniciansScreen extends StatefulWidget {
  String id;
  AllTechniciansScreen({super.key, required this.id});

  @override
  State<AllTechniciansScreen> createState() => _AllTechniciansScreenState();
}

class _AllTechniciansScreenState extends State<AllTechniciansScreen> {
  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    callMethods();
    super.initState();
  }

  callMethods() async {
    await authContollers.biddingListController(id: '1');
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "Select Technician",
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(authContollers.biddingListData.value?.biddings?.length ?? 0, (index) {
                        var data = authContollers.biddingListData.value?.biddings?[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4))],
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Avatar
                                  CircleAvatar(radius: 28, backgroundImage: NetworkImage(data?.technicians?.profileMedia ?? "")),
                                  const SizedBox(width: 12),
                                  // Details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(children: [Text(data?.technicians?.categoryName ?? "", style: AppTextStyles.boldTextStyle().copyWith(fontSize: 16))]),
                                        const SizedBox(height: 0),
                                        Text(
                                          data?.technicians?.name ?? "",
                                          style: AppTextStyles.boldTextStyle().copyWith(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w500),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(Icons.star, color: Colors.amber, size: 16),
                                            Text("${data?.technicians?.rating ?? ""} • ${data?.technicians?.totalJobs ?? ""} Jobs", style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: Colors.grey[600])),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomButton(name: "Hire", onTap: () {}, color: AppColors.primaryColor, textColor: Colors.white, borderRadius: 12, isTitleCenter: true, width: double.infinity),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: CustomButton(
                                      name: "View Profile",
                                      onTap: () {
                                        Get.to(() => TechnicianProfileScreen(id: (data?.technicians?.id ?? 0).toString()));
                                      },
                                      color: Colors.white,
                                      textColor: AppColors.primaryColor,
                                      borderColor: AppColors.primaryColor,
                                      borderRadius: 12,
                                      isTitleCenter: true,
                                      width: double.infinity,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
