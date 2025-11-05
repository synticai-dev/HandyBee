import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class MediaController extends GetxController {
  final files = <File>[].obs;
  final isVideoList = <bool>[].obs;
  final videoControllers = <VideoPlayerController>[].obs;
  final isLoading = false.obs;

  Future<void> pickMultipleMedia() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultipleMedia();

    if (pickedFiles.isEmpty) return;

    isLoading.value = true;
    clearAllMedia();

    final tempFiles = <File>[];
    final tempIsVideo = <bool>[];
    final tempControllers = <VideoPlayerController>[];

    for (var pickedFile in pickedFiles) {
      final file = File(pickedFile.path);
      tempFiles.add(file);

      if (pickedFile.path.endsWith(".mp4") || pickedFile.path.endsWith(".mov") || pickedFile.path.endsWith(".avi")) {
        tempIsVideo.add(true);
        final controller = VideoPlayerController.file(file);
        await controller.initialize();
        tempControllers.add(controller);
      } else {
        tempIsVideo.add(false);
        tempControllers.add(VideoPlayerController.network(''));
      }
    }

    // Update observable lists only once after all initializations
    files.assignAll(tempFiles);
    isVideoList.assignAll(tempIsVideo);
    videoControllers.assignAll(tempControllers);

    isLoading.value = false;
  }

  void togglePlayPauseButton(int index) {
    final controller = videoControllers[index];
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  void clearAllMedia() {
    for (var controller in videoControllers) {
      controller.dispose();
    }
    files.clear();
    isVideoList.clear();
    videoControllers.clear();
  }

  final Rx<File?> file = Rx<File?>(null);
  final RxBool isVideo = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isVideoInitialized = false.obs; // 👈 NEW reactive flag

  VideoPlayerController? videoController;

  Future<void> pickMedia() async {
    final picker = ImagePicker();
    final picked = await picker.pickMedia();

    if (picked != null) {
      file.value = File(picked.path);
      isVideo.value = picked.path.toLowerCase().endsWith('.mp4') || picked.path.toLowerCase().endsWith('.mov') || picked.path.toLowerCase().endsWith('.avi');

      if (isVideo.value) {
        videoController?.dispose();
        isVideoInitialized.value = false; // reset

        videoController = VideoPlayerController.file(file.value!)
          ..initialize().then((_) {
            videoController!.play();
            isPlaying.value = true;
            isVideoInitialized.value = true; // 👈 trigger rebuild

            videoController!.addListener(() {
              if (videoController != null) {
                isPlaying.value = videoController!.value.isPlaying;
              }
            });
          });
      }
    }
  }

  void togglePlayPause() {
    if (videoController == null) return;
    if (videoController!.value.isPlaying) {
      videoController!.pause();
      isPlaying.value = false;
    } else {
      videoController!.play();
      isPlaying.value = true;
    }
  }

  @override
  void onClose() {
    for (var controller in videoControllers) {
      controller.dispose();
    }
    super.onClose();
  }
}
