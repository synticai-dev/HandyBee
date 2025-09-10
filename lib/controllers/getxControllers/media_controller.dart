import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class MediaController extends GetxController {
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
    videoController?.dispose();
    super.onClose();
  }
}
