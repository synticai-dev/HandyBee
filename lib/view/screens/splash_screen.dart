// // import 'package:flutter/material.dart';
// // import 'package:flutter_svg/svg.dart';
// // import 'package:get/get.dart';
// // import 'package:handy_bee_app/view/screens/welcome_screen.dart';

// // class SplashScreen extends StatefulWidget {
// //   const SplashScreen({super.key});

// //   @override
// //   State<SplashScreen> createState() => _SplashScreenState();
// // }

// // class _SplashScreenState extends State<SplashScreen> {
// //   @override
// //   void initState() {
// //     Future.delayed(Duration(seconds: 3), () => Get.to(() => WelcomeScreen()));
// //     super.initState();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     Size size = MediaQuery.of(context).size;
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SizedBox(
// //         height: size.height,
// //         width: size.width,
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [Padding(padding: const EdgeInsets.all(12.0), child: Image.asset("assets/images/Handy BeeV1 2.png"))],
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
// import 'package:get/get.dart';
// import 'package:handy_bee_app/view/screens/welcome_screen.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.asset("assets/images/HandyBee_Vertical(23-8-25).mp4")
//       ..initialize().then((_) {
//         _controller.play();
//         _controller.setLooping(false);
//         setState(() {});
//       });

//     _controller.addListener(() {
//       if (_controller.value.position >= _controller.value.duration && !_controller.value.isPlaying) {
//         Get.off(() => const WelcomeScreen());
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: _controller.value.isInitialized ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)) : const CircularProgressIndicator(),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/view/screens/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/images/handybeeLogo.mp4")
      ..initialize().then((_) {
        _controller.play();
        setState(() {});
      });

    _controller.addListener(() {
      final bool isEnded = _controller.value.position >= _controller.value.duration;
      if (isEnded && mounted) {
        Get.off(() => WelcomeScreen());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: mediaQuerySize.height,
        width: mediaQuerySize.width,
        child: Center(
          child: _controller.value.isInitialized ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)) : const CircularProgressIndicator(),
        ),
      ),
    );
  }
}
