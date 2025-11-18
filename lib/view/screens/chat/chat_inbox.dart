import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'chat_conversation.dart';
import 'package:timeago/timeago.dart' as timeago;

class ChatInbox extends StatefulWidget {
  final VoidCallback? onVisible;

  const ChatInbox({super.key, this.onVisible});

  @override
  State<ChatInbox> createState() => _ChatInboxState();

  static Widget buildUserRounded(String pic, void Function()? onTap, bool isOnline) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,

                border: Border.all(color: Colors.black12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: pic,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                ),
              ),
            ),
          ),
        ),
        isOnline
            ? SizedBox()
            : Positioned(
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
    authController.setUserOnlineStatus(true);
  }

  @override
  Widget build(BuildContext context) {
    widget.onVisible?.call();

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
                                              contactNumber: "",
                                              receiverId: (authController.chatContactsData.value!.data[index].chatUser?.id).toString(),
                                              name: authController.chatContactsData.value!.data[index].chatUser?.name ?? "",
                                              imagePic: authController.chatContactsData.value!.data[index].chatUser?.media ?? '',
                                              chatId: authController.chatContactsData.value!.data[index].id.toString(),
                                            ),
                                            fullscreenDialog: true,
                                          );
                                        }, authController.chatContactsData.value!.data[index].isOnline!),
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
                                        contactNumber: "",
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
          leading: Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,

              border: Border.all(color: Colors.black12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: pic,
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
              ),
            ),
          ),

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
