import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';

import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/chat/chat_conversation.dart';
import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:video_player/video_player.dart';

class ViewBidsScreen extends StatefulWidget {
  final String id;
  const ViewBidsScreen({super.key, required this.id});

  @override
  State<ViewBidsScreen> createState() => _ViewBidsScreenState();
}

class _ViewBidsScreenState extends State<ViewBidsScreen> {
  AuthContollers authContollers = Get.find();

  @override
  void initState() {
    super.initState();
    callMethods();
  }

  callMethods() async {
    await authContollers.biddingListController(id: widget.id);
    isExpanded.value = List.generate(authContollers.biddingListData.value!.biddings.length, (index) => false);
    print(isExpanded.value);
  }

  RxList<bool> isExpanded = <bool>[].obs;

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
                    Expanded(child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            "view_bids".tr,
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
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
                  child: Obx(() {
                    return authContollers.biddingListLoading.value
                        ? Center(child: CircularProgressIndicator(color: AppColors.primaryColor))
                        : authContollers.biddingListData.value!.biddings?.isEmpty ?? true
                        ? Center(child: Text("no_bids".tr))
                        : SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(authContollers.biddingListData.value?.biddings?.length ?? 0, (index) {
                                bool isVideo(String url) => url.endsWith('.mp4') || url.endsWith('.mov') || url.endsWith('.avi') || url.contains('video');

                                var data = authContollers.biddingListData.value?.biddings?[index];
                                return Card(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  elevation: 3,
                                  margin: const EdgeInsets.all(12),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Top Row (Profile info)
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 55,
                                              width: 55,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,

                                                border: Border.all(color: Colors.black12),
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(12),
                                                child: CachedNetworkImage(
                                                  imageUrl: (data?.technicians?.profileMedia ?? ""),
                                                  fit: BoxFit.cover,
                                                  placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                  errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                ),
                                              ),
                                            ),

                                            // CircleAvatar(radius: 25, backgroundImage: NetworkImage(data?.technicians?.profileMedia ?? "")),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Icon(Icons.star, size: 17, color: AppColors.amberColor),

                                                      Expanded(
                                                        child: Text(" ${data?.technicians?.categoryName ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 4),

                                                  // Text(data?.technicians?.categoryName ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                                  Row(
                                                    children: [
                                                      Icon(Icons.person, size: 17, color: AppColors.amberColor),

                                                      Expanded(
                                                        child: Text(" ${data?.technicians?.name ?? ""}", style: AppTextStyles.simpleTextStyle().copyWith(color: AppColors.blackColor, fontSize: 12)),
                                                      ),
                                                    ],
                                                  ),
                                                  // Text(data?.technicians?.name ?? "", style: TextStyle(color: Colors.grey.shade700)),
                                                  const SizedBox(height: 4),
                                                  Row(
                                                    children: [
                                                      const Icon(Icons.star_border_purple500, color: Colors.amber, size: 16),
                                                      const SizedBox(width: 4),
                                                      Text('${data?.technicians?.rating ?? ""}', style: const TextStyle(fontWeight: FontWeight.w500)),
                                                      const SizedBox(width: 6),
                                                      Text('•  ${data?.technicians?.totalJobs ?? ""} Jobs', style: TextStyle(color: Colors.grey.shade600)),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 4),

                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Icon(Icons.description, size: 17, color: Colors.amber),
                                                          const SizedBox(width: 5),
                                                          Expanded(
                                                            child: Obx(() {
                                                              return Text(
                                                                data?.description ?? "",
                                                                maxLines: isExpanded[index] ? null : 1,
                                                                overflow: isExpanded[index] ? TextOverflow.visible : TextOverflow.ellipsis,
                                                                style: const TextStyle(fontSize: 12, color: Colors.black),
                                                              );
                                                            }),
                                                          ),
                                                        ],
                                                      ),
                                                      if ((data?.description?.length ?? 0) > 50)
                                                        GestureDetector(
                                                          onTap: () {
                                                            // ✅ Fix: create a new list to trigger GetX reactivity
                                                            final updatedList = List<bool>.from(isExpanded);
                                                            updatedList[index] = !updatedList[index];
                                                            isExpanded.value = updatedList; // reassign to trigger UI update
                                                          },
                                                          child: Obx(() {
                                                            return Padding(
                                                              padding: const EdgeInsets.only(left: 22.0, top: 2),
                                                              child: Text(
                                                                isExpanded[index] ? "Read less" : "Read more",
                                                                style: const TextStyle(fontSize: 12, color: Colors.blue, fontWeight: FontWeight.w500),
                                                              ),
                                                            );
                                                          }),
                                                        ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  'Rs. ${data?.budget ?? ""}',
                                                  style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 14),
                                                ),
                                                Text("${data?.time ?? ""} hours", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                                SizedBox(height: 2),
                                                GestureDetector(
                                                  onTap: () {
                                                    Get.to(
                                                      () => ChatScreen(
                                                        chatId: (data?.technicians?.chatId).toString(),
                                                        imagePic: data?.technicians?.profileMedia ?? "",
                                                        name: data?.technicians?.username ?? "",
                                                        receiverId: (data?.technicians?.userId ?? 0).toString(),
                                                        contactNumber: "",
                                                        isUserAlreadyExsist: data?.technicians?.chatId != null,
                                                      ),
                                                    );
                                                  },
                                                  child: Icon(Icons.chat, color: AppColors.primaryColor),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 10),

                                        // Media thumbnails
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: List.generate(data?.bidingMedias.length ?? 0, (index) {
                                              var mediaurl = data?.bidingMedias[index].media;

                                              return GestureDetector(
                                                onTap: () {
                                                  var mediaurl = data?.bidingMedias[index].media;
                                                  if (isVideo(mediaurl ?? "")) {
                                                    Get.to(() => VideoPlayerScreen(videoUrl: mediaurl ?? ""));
                                                  } else {
                                                    Get.to(() => ImageViewerScreen(imageUrl: mediaurl ?? ""));
                                                  }
                                                },
                                                child: Container(
                                                  margin: const EdgeInsets.only(right: 8),
                                                  width: 60,
                                                  height: 60,
                                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey.shade200),
                                                  child: !isVideo(mediaurl ?? "")
                                                      ? Container(
                                                          clipBehavior: Clip.antiAliasWithSaveLayer,
                                                          height: 55,
                                                          width: 55,
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius: BorderRadius.circular(12),
                                                            border: Border.all(color: Colors.black12),
                                                          ),
                                                          child: ClipRRect(
                                                            child: CachedNetworkImage(
                                                              imageUrl: mediaurl!,
                                                              fit: BoxFit.cover,
                                                              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
                                                              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                            ),
                                                          ),
                                                        )
                                                      : isVideo(mediaurl ?? "")
                                                      ? const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30))
                                                      : null,
                                                ),
                                              );
                                            }),
                                          ),
                                        ),

                                        const SizedBox(height: 12),

                                        // Buttons
                                        SizedBox(
                                          width: size.width,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: CustomButton(
                                                  // isLoading: isLoading,
                                                  name: "hire".tr,
                                                  onTap: () async {
                                                    await authContollers.acceptBidController(id: data?.id.toString() ?? "", index: index).then((value) {
                                                      if (value == true) {
                                                        Get.offAll(() => BottomNavScreen());
                                                      }
                                                    });
                                                  },
                                                  color: AppColors.primaryColor,
                                                  textColor: Colors.white,
                                                  borderRadius: 12,
                                                  isTitleCenter: true,
                                                  width: double.infinity,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: CustomButton(
                                                  name: "view_profile".tr,
                                                  onTap: () {
                                                    Get.to(() => TechnicianProfileScreen(bidId: data?.id.toString() ?? "", id: (data?.technicians?.id ?? 0).toString()));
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
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ),
                          );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class PlumberCard extends StatelessWidget {
//   final String name;
//   final String title;
//   final double rating;
//   final int jobs;
//   final String price;
//   final String duration;
//   final List<String> mediaUrls; // Can contain image or video URLs

//   const PlumberCard({super.key, required this.name, required this.title, required this.rating, required this.jobs, required this.price, required this.duration, required this.mediaUrls});

//   bool isVideo(String url) => url.endsWith('.mp4') || url.endsWith('.mov') || url.endsWith('.avi') || url.contains('video');

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       elevation: 3,
//       margin: const EdgeInsets.all(12),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Top Row (Profile info)
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const CircleAvatar(radius: 25, backgroundImage: AssetImage('assets/profile.jpg')),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       Text(name, style: TextStyle(color: Colors.grey.shade700)),
//                       const SizedBox(height: 4),
//                       Row(
//                         children: [
//                           const Icon(Icons.star, color: Colors.amber, size: 16),
//                           const SizedBox(width: 4),
//                           Text('$rating', style: const TextStyle(fontWeight: FontWeight.w500)),
//                           const SizedBox(width: 6),
//                           Text('•  $jobs Jobs', style: TextStyle(color: Colors.grey.shade600)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       'Rs. $price',
//                       style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 14),
//                     ),
//                     Text(duration, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//                     const SizedBox(height: 6),
//                     const Icon(Icons.chat_bubble_outline, color: Colors.orange, size: 18),
//                   ],
//                 ),
//               ],
//             ),

//             const SizedBox(height: 10),

//             // Media thumbnails
//             Row(
//               children: mediaUrls.map((url) {
//                 return GestureDetector(
//                   onTap: () {
//                     if (isVideo(url)) {
//                       Get.to(() => VideoPlayerScreen(videoUrl: url));
//                     } else {
//                       Get.to(() => ImageViewerScreen(imageUrl: url));
//                     }
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.only(right: 8),
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(8),
//                       image: !isVideo(url) ? DecorationImage(image: NetworkImage(url), fit: BoxFit.cover) : null,
//                       color: Colors.grey.shade200,
//                     ),
//                     child: isVideo(url) ? const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30)) : null,
//                   ),
//                 );
//               }).toList(),
//             ),

//             const SizedBox(height: 12),

//             // Buttons
//             Row(
//               children: [
//                 CustomButton(
//                   isLoading: isLoading,
//                   name: "hire".tr,
//                   onTap: () async {
//                     await authContollers.acceptBidController(id: data?.id.toString() ?? "", index: index).then((value) {
//                       if (value == true) {
//                         Get.off(() => HomeScreen());
//                       }
//                     });
//                   },
//                   color: AppColors.primaryColor,
//                   textColor: Colors.white,
//                   borderRadius: 12,
//                   isTitleCenter: true,
//                   width: double.infinity,
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: CustomButton(
//                     name: "view_profile".tr,
//                     onTap: () {
//                       Get.to(() => TechnicianProfileScreen(id: (data?.technicians?.id ?? 0).toString()));
//                     },
//                     color: Colors.white,
//                     textColor: AppColors.primaryColor,
//                     borderColor: AppColors.primaryColor,
//                     borderRadius: 12,
//                     isTitleCenter: true,
//                     width: double.infinity,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class ImageViewerScreen extends StatelessWidget {
  final String imageUrl;
  const ImageViewerScreen({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,

            border: Border.all(color: Colors.black12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.contain,
              placeholder: (context, url) => Center(child: CircularProgressIndicator(strokeWidth: 2)),
              errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
            ),
          ),
        ),
      ),
    );
  }
}

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;
  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool isPlaying = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        _controller.play();
        setState(() {});
      });
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black),
      body: Center(
        child: _controller.value.isInitialized
            ? Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
                  GestureDetector(
                    onTap: () {
                      if (_controller.value.isPlaying) {
                        _controller.pause();
                      } else {
                        _controller.play();
                      }
                      setState(() {});
                    },
                    child: Icon(_controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle, color: Colors.white, size: 60),
                  ),
                ],
              )
            : const CircularProgressIndicator(color: Colors.orange),
      ),
    );
  }
}
