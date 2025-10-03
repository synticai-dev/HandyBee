import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'chat_conversation.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatInbox extends StatefulWidget {
  const ChatInbox({super.key});

  @override
  State<ChatInbox> createState() => _ChatInboxState();

  static buildUserRounded(String pic, void Function()? onTap) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 50,
            height: 50,
            margin: EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(image: NetworkImage(pic), fit: BoxFit.cover),
            ),
          ),
        ),
        Positioned(
          bottom: 1,
          right: 1,
          child: Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.whiteColor, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatInboxState extends State<ChatInbox> {
  final authController = Get.find<AuthContollers>();

  @override
  void initState() {
    super.initState();
    // ✅ Defer method call until after first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.getContactsDataController();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: mediaQuerySize.height.h,
          width: mediaQuerySize.width.w,
          color: AppColors.blueColor,

          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.03.w, vertical: mediaQuerySize.height * 0.03.h),
                child: Row(
                  children: [
                    Expanded(child: SizedBox()),
                    Center(
                      child: Text(
                        "chat".tr,
                        style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.whiteColor),
                      ),
                    ),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: mediaQuerySize.width.w,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: SingleChildScrollView(
                    child: Obx(() {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.02.w),
                        child: authController.getContactsLoading.value
                            ? Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Center(child: CircularProgressIndicator(color: Colors.black)),
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: mediaQuerySize.height * 0.04.h),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: List.generate(
                                        authController.chatContactsData.value?.data.length ?? 0,
                                        (index) => ChatInbox.buildUserRounded(authController.chatContactsData.value!.data[index].chatUser?.media ?? "https://via.placeholder.com/150", () {
                                          Get.to(
                                            () => ChatScreen(
                                              isUserAlreadyExsist: true,
                                              contactNumber: authController.chatContactsData.value!.data[index].chatUser?.phoneNumber ?? "",
                                              receiverId: (authController.chatContactsData.value!.data[index].chatUser?.id).toString(),
                                              name: authController.chatContactsData.value!.data[index].chatUser?.name ?? "",
                                              imagePic: authController.chatContactsData.value!.data[index].chatUser?.media ?? '',
                                              chatId: authController.chatContactsData.value!.data[index].id.toString(),
                                            ),
                                            fullscreenDialog: true,
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: mediaQuerySize.height * 0.015.h),
                                  Container(
                                    margin: EdgeInsets.only(left: mediaQuerySize.width * 0.025.w),
                                    child: Text("messages".tr, style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 14, color: AppColors.lightBlackColor)),
                                  ),
                                  SizedBox(height: 5),
                                  Column(
                                    children: List.generate(
                                      authController.chatContactsData.value?.data.length ?? 0,
                                      (index) => buildInboxListTile(
                                        contactNumber: authController.chatContactsData.value!.data[index].chatUser?.phoneNumber ?? "",
                                        receiverId: (authController.chatContactsData.value!.data[index].chatUser?.id ?? 0).toString(),
                                        pic: authController.chatContactsData.value!.data[index].chatUser?.media ?? "https://via.placeholder.com/150",
                                        lastMessage: authController.chatContactsData.value?.data[index].latestMessage?.message ?? "",
                                        name: authController.chatContactsData.value!.data[index].chatUser?.name ?? "",
                                        latestTime: authController.chatContactsData.value!.data[index].latestMessage?.createdAt ?? DateTime.now(),
                                        id: authController.chatContactsData.value!.data[index].id.toString(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInboxListTile({required String pic, required String name, required String lastMessage, required DateTime latestTime, required String id, required String receiverId, required String contactNumber}) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ChatScreen(isUserAlreadyExsist: true, contactNumber: contactNumber, chatId: id, name: name, imagePic: pic, receiverId: receiverId), fullscreenDialog: true);
      },
      child: Card(
        surfaceTintColor: AppColors.whiteColor,
        color: AppColors.whiteColor,
        margin: EdgeInsets.all(10),
        elevation: 5,
        child: ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(pic), radius: 25),
          title: Text(name, style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 14, color: AppColors.blackColor)),
          subtitle: Text(lastMessage, style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 12, color: AppColors.blackColor)),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Text(timeago.format(latestTime), style: AppTextStyles.simpleTextStyle().copyWith(fontSize: 10, color: AppColors.blackColor))],
          ),
        ),
      ),
    );
  }
}
