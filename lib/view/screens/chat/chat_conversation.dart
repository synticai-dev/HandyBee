import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
import 'package:handy_bee_app/view/commonWidgets/file_preview_widget.dart';
import 'package:handy_bee_app/view/screens/chat/chat_inbox.dart';
import 'package:handy_bee_app/view/screens/play_video_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ChatScreen extends StatefulWidget {
  String contactNumber;

  bool isUserAlreadyExsist;

  String chatId;
  String receiverId;
  String name;
  String imagePic;
  ChatScreen({super.key, required this.chatId, required this.imagePic, required this.name, required this.receiverId, required this.contactNumber, required this.isUserAlreadyExsist});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  RxBool fetchMessagesLoading = true.obs;
  final TextEditingController messageController = TextEditingController();

  RxString pickedFile = ''.obs;
  AuthContollers authController = Get.find();
  @override
  void initState() {
    super.initState();
    callMethods();
    fetchMessagesLoading.value = false;
  }

  callMethods() async {
    authController.messages.clear();

    if (widget.isUserAlreadyExsist) {
      await authController.fetchChatMessages(chatThreadId: widget.chatId);
    }
    authController.listenToUserOnlineStatus(widget.receiverId);
  }

  @override
  void dispose() {
    authController.cancelChatListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: () async {
        authController.cancelChatListener();
        return true;
      },
      child: SafeArea(
        child: Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            leading: Container(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                ),
              ),
            ),
            title: Row(
              children: [
                Obx(() {
                  return ChatInbox.buildUserRounded(widget.imagePic, () {}, authController.isOnline.value ? false : true);
                }),
                SizedBox(width: 5),
                Obx(() {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name,
                        style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                      authController.isOnline.value
                          ? Text(
                              "Online",
                              style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w300),
                            )
                          : SizedBox(),
                    ],
                  );
                }),
              ],
            ),
          ),
          body: Container(
            color: AppColors.blueColor,
            child: Container(
              height: mediaQuerySize.height.h,
              width: mediaQuerySize.width.w,
              child: Container(
                margin: EdgeInsets.only(top: 130),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                ),
                child: Obx(() {
                  return SizedBox(
                    child: fetchMessagesLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : Column(
                            children: [
                              // Chat messages
                              Expanded(
                                child: Obx(
                                  () => ListView.builder(
                                    reverse: true,
                                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    itemCount: authController.messages.length,
                                    itemBuilder: (context, index) {
                                      final message = authController.messages[authController.messages.length - 1 - index];
                                      final bool isMe = message["isSentByMe"];
                                      final bool isRead = message["is_read"];

                                      final bool isDelivered = message["is_delivered"];

                                      final String mediaType = message["media_type"];
                                      final String mediaUrl = message["media"] ?? "";
                                      final String extension = mediaUrl.split('.').last.toLowerCase();

                                      Widget messageContent;

                                      // Handle text and media types
                                      if (mediaType == "text") {
                                        messageContent = Container(
                                          padding: EdgeInsets.all(12),
                                          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                                          decoration: BoxDecoration(
                                            color: isMe ? Color(0xFFD9FDD3) : Colors.white,
                                            borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10), bottomLeft: isMe ? Radius.circular(10) : Radius.circular(0), bottomRight: isMe ? Radius.circular(0) : Radius.circular(10)),
                                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(1, 1))],
                                          ),
                                          child: Text(message["message"] ?? '', style: TextStyle(color: Colors.black87, fontSize: 15, height: 1.3)),
                                        );
                                      } else if (mediaType == "media") {
                                        if (["jpg", "jpeg", "png", "gif", "webp"].contains(extension)) {
                                          messageContent = Container(
                                            clipBehavior: Clip.antiAliasWithSaveLayer,
                                            height: 200,
                                            width: 150,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: Colors.black12),
                                            ),
                                            child: CachedNetworkImage(
                                              imageUrl: mediaUrl,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                            ),
                                          );
                                        } else if (["mp4", "mov"].contains(extension)) {
                                          messageContent = GestureDetector(
                                            onTap: () {
                                              Navigator.push(context, MaterialPageRoute(builder: (_) => VideoPlayerScreen(videoUrl: mediaUrl)));
                                            },
                                            child: Container(
                                              width: 200,
                                              height: 120,
                                              decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(10)),
                                              child: Center(child: Icon(Icons.play_circle_fill, size: 40, color: Colors.black54)),
                                            ),
                                          );
                                        } else if (extension == "pdf") {
                                          messageContent = GestureDetector(
                                            onTap: () {
                                              Navigator.push(context, MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: mediaUrl)));
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                border: Border.all(color: Colors.grey.shade300),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(Icons.picture_as_pdf, size: 35, color: Colors.red),
                                                  SizedBox(width: 8),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "SarwanKhan_Ui/_Ux_Designer",
                                                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                      Text("867 Kb PDF", style: TextStyle(fontSize: 11, color: Colors.grey)),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        } else {
                                          messageContent = Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.insert_drive_file), SizedBox(width: 8), Text("File")]);
                                        }
                                      } else {
                                        messageContent = Text("Unsupported message type");
                                      }

                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 6),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                                          children: [
                                            if (!isMe)
                                              Container(
                                                height: 40,
                                                width: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,

                                                  border: Border.all(color: Colors.black12),
                                                ),
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(12),
                                                  child: CachedNetworkImage(
                                                    imageUrl: widget.imagePic,
                                                    fit: BoxFit.cover,
                                                    placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                    errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                  ),
                                                ),
                                              ),

                                            if (!isMe) SizedBox(width: 8),
                                            Column(
                                              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                                              children: [
                                                messageContent,
                                                SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Text(message["time"] ?? '', style: TextStyle(fontSize: 11, color: Colors.grey)),
                                                    isMe
                                                        ? isRead
                                                              ? SvgPicture.asset('assets/svgs/doubleTick.svg', color: Colors.blue)
                                                              : isDelivered
                                                              ? SvgPicture.asset('assets/svgs/doubleTick.svg', color: Colors.grey)
                                                              : SvgPicture.asset('assets/svgs/singleTick.svg', color: Colors.grey)
                                                        : SizedBox(),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              messageController.text = "On my way";
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(right: 8),
                                              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                              decoration: BoxDecoration(
                                                border: Border.all(color: AppColors.primaryColor),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Text("On My Way", style: TextStyle(color: Colors.black87, fontSize: 14)),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              messageController.text = "Please share location";
                                            },
                                            child: Container(
                                              margin: EdgeInsets.only(right: 8),
                                              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                              decoration: BoxDecoration(
                                                border: Border.all(color: AppColors.primaryColor),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Text("Please Share Location", style: TextStyle(color: Colors.black87, fontSize: 14)),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Input field
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      margin: EdgeInsets.only(left: 10, right: 10, bottom: 6, top: 20),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          IconButton(
                                            icon: Icon(Icons.attach_file, color: Colors.grey[700]),
                                            onPressed: () {
                                              showFilePickerDialog(context);
                                            },
                                          ),
                                          Expanded(
                                            child: CustomField(text: "write_your_message".tr, color: Colors.white, controller: messageController),
                                          ),
                                          SizedBox(width: 8),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: GestureDetector(
                                        onTap: () async {
                                          if (messageController.text.isEmpty) return;

                                          await authController.sendMessageController(id: widget.receiverId, message: messageController.text);

                                          messageController.clear();
                                          await authController.getContactsDataController();

                                          if (!widget.isUserAlreadyExsist) {
                                            await authController.fetchChatMessages(chatThreadId: authController.chatIdFromSendMessage.value);
                                            widget.isUserAlreadyExsist = true;
                                          }
                                        },
                                        child: Obx(() {
                                          return Container(
                                            padding: EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: LinearGradient(colors: [AppColors.primaryColor, Color.fromARGB(158, 199, 163, 116)], begin: Alignment.centerLeft, end: Alignment.topRight),
                                            ),
                                            child: authController.messageSendLoading.value ? SizedBox(height: 22, width: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : Icon(Icons.send, color: Colors.white),
                                          );
                                        }),
                                      ),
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
      ),
    );
  }

  void launchDialer(String phoneNumber) async {
    final Uri dialerUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(dialerUri)) {
      await launchUrl(dialerUri);
    } else {
      throw 'Could not launch dialer';
    }
  }

  void showFilePickerDialog(BuildContext context) {
    FilePickerResult? pickedResult;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            Widget buildPreview() {
              if (pickedResult == null) return SizedBox();

              final file = pickedResult!.files.single;
              final extension = file.extension?.toLowerCase() ?? '';
              final filePath = file.path;

              if (filePath == null) return Text("Invalid file");

              if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(extension)) {
                // Image Preview
                return Image.file(File(filePath), height: 200);
              } else if (['mp4', 'mov', 'avi'].contains(extension)) {
                // Video Preview (just display info, you can add video player if needed)
                return Column(children: [Icon(Icons.videocam, size: 60), SizedBox(height: 8), Text("Video: ${file.name}")]);
              } else if (['mp3', 'wav', 'aac'].contains(extension)) {
                // Audio Preview (just display info)
                return Column(children: [Icon(Icons.audiotrack, size: 60), SizedBox(height: 8), Text("Audio: ${file.name}")]);
              } else if (['pdf'].contains(extension)) {
                // PDF Preview
                return Column(
                  children: [
                    Icon(Icons.picture_as_pdf, size: 60, color: Colors.red),
                    SizedBox(height: 8),
                    Text("PDF: ${file.name}"),
                  ],
                );
              } else {
                // Generic file preview
                return Column(children: [Icon(Icons.insert_drive_file, size: 60), SizedBox(height: 8), Text("File: ${file.name}")]);
              }
            }

            return AlertDialog(
              title: Text("file_preview".tr),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (pickedResult == null)
                      ElevatedButton(
                        onPressed: () async {
                          pickedResult = await FilePicker.platform.pickFiles();
                          if (pickedResult != null) {
                            setState(() {});
                          }
                        },
                        child: Text("choose_file".tr),
                      ),
                    if (pickedResult != null) buildPreview(),
                  ],
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: Text("cancel".tr)),
                ElevatedButton(
                  onPressed: pickedResult != null
                      ? () async {
                          String filePath = pickedResult!.files.single.path!;
                          print("Send File Path: $filePath");

                          await authController.sendMessageController(id: widget.receiverId, media: filePath).then((value) {
                            Navigator.pop(context);
                          });
                        }
                      : null,
                  child: Text("send".tr),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
