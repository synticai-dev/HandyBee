import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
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
    widget.isUserAlreadyExsist ? await authController.fetchChatMessages(chatThreadId: widget.chatId) : null;
    fetchMessagesLoading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return SafeArea(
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
              ChatInbox.buildUserRounded(widget.imagePic, () {}),
              SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "Online",
                    style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ],
          ),
        ),
        body: Container(
          color: AppColors.blueColor,
          child: Container(
            height: mediaQuerySize.height.h,
            width: mediaQuerySize.width.w,
            child: Obx(() {
              return Container(
                margin: EdgeInsets.only(top: 130),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                ),
                child: fetchMessagesLoading.value
                    ? Center(child: CircularProgressIndicator(color: Colors.black))
                    : Column(
                        children: [
                          Expanded(
                            child: Obx(
                              () => ListView.builder(
                                reverse: true,
                                itemCount: authController.messages.length,
                                itemBuilder: (context, index) {
                                  final message = authController.messages[authController.messages.length - 1 - index];
                                  final bool isMe = message["isSentByMe"];
                                  final String mediaType = message["media_type"];
                                  final String mediaUrl = message["media"] ?? "";
                                  final String extension = mediaUrl.split('.').last.toLowerCase();

                                  Widget messageContent;

                                  if (mediaType == "text") {
                                    messageContent = Container(
                                      padding: EdgeInsets.all(10.0),
                                      decoration: BoxDecoration(color: isMe ? Color(0xFFF3FFF4) : Colors.grey.shade300, borderRadius: BorderRadius.circular(10.0)),
                                      child: Text(message["message"] ?? '', style: TextStyle(color: isMe ? Color(0xFF676767) : Colors.black)),
                                    );
                                  } else if (mediaType == "media") {
                                    if (["jpg", "jpeg", "png", "gif", "webp"].contains(extension)) {
                                      messageContent = ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(mediaUrl, width: 200));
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
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.picture_as_pdf, size: 40, color: Colors.red),
                                            SizedBox(width: 8),
                                            Text("Open PDF"),
                                          ],
                                        ),
                                      );
                                    } else {
                                      messageContent = Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.insert_drive_file), SizedBox(width: 8), Text("File")]);
                                    }
                                  } else {
                                    messageContent = Text("Unsupported message type");
                                  }

                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                                      children: isMe
                                          ? [
                                              // Sent message (right side)
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    messageContent,
                                                    SizedBox(height: 4),
                                                    Text(message["time"] ?? '', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                                  ],
                                                ),
                                              ),
                                            ]
                                          : [
                                              // Received message (left side)
                                              CircleAvatar(radius: 20, backgroundImage: NetworkImage(widget.imagePic)),
                                              SizedBox(width: 8),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    messageContent,
                                                    SizedBox(height: 4),
                                                    Text(message["time"] ?? '', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          // Input field + Send button
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: messageController,
                                    decoration: InputDecoration(
                                      prefixIcon: GestureDetector(
                                        onTap: () {
                                          showFilePickerDialog(context);
                                        },
                                        child: Icon(Icons.attach_file),
                                      ),
                                      hintText: "write_your_message".tr,
                                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.0),
                                GestureDetector(
                                  onTap: () async {
                                    if (messageController.text.isEmpty) return;

                                    await authController.sendMessageController(id: widget.receiverId, message: messageController.text);

                                    messageController.clear();
                                    await authController.getContactsDataController();

                                    if (!widget.isUserAlreadyExsist) {
                                      await authController.fetchChatMessages(chatThreadId: authController.chatIdFromSendMessage.value);
                                      print("Congrats method called");
                                      widget.isUserAlreadyExsist = true;
                                    }
                                  },
                                  child: Obx(() {
                                    return Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        gradient: LinearGradient(colors: [AppColors.primaryColor, Color.fromARGB(158, 199, 163, 116)], begin: Alignment.centerLeft, end: Alignment.topRight),
                                      ),
                                      padding: EdgeInsets.all(15),
                                      child: authController.messageSendLoading.value
                                          ? SizedBox(
                                              height: 25,
                                              child: FittedBox(
                                                child: Center(child: CircularProgressIndicator(color: Colors.white)),
                                              ),
                                            )
                                          : Icon(Icons.send),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              );
            }),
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
