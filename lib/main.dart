import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/language_controller.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
import 'package:handy_bee_app/firebase_options.dart';
import 'package:handy_bee_app/localization/translation_service.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/splash_screen.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

/// 🔹 Background message handler
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("📩 Background message received: ${message.messageId}");
}

/// 🔹 Local notifications plugin
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'default_channel_id',
  'Default Notifications',
  description: 'This channel is used for default notifications.',
  importance: Importance.high,
);

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      await MySharedPreferences.init();

      Get.put(LanguageController());

      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/launcher_icon');

      const DarwinInitializationSettings iosSettings =
          DarwinInitializationSettings();

      final InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await flutterLocalNotificationsPlugin.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (_) {
          Get.to(() => AllNotificationsScreen());
        },
      );

      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);

      runApp(const MyApp());
    },
    (error, stack) {
      print('🔥 Uncaught Error: $error');
      print(stack);
    },
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthContollers authContollers = Get.put(AuthContollers());

  @override
  void initState() {
    super.initState();
    _setupFCM();
    authContollers.skillsController();
    authContollers.categoriesController();
  }

  /// 🔹 Setup Firebase Cloud Messaging safely
  Future<void> _setupFCM() async {
    await _requestNotificationPermission();
    await _initFCMSafely();

    /// Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      final android = message.notification?.android;

      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              icon: '@mipmap/launcher_icon',
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
        );
      }
    });

    /// Opened from terminated
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        Get.to(() => AllNotificationsScreen());
      }
    });

    /// Opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((_) {
      Get.to(() => AllNotificationsScreen());
    });

    /// Token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((token) {
      print("🔄 Refreshed FCM Token: $token");
    });
  }

  /// 🔹 Request permissions
  Future<void> _requestNotificationPermission() async {
    if (Platform.isAndroid) {
      await Permission.notification.request();
    } else if (Platform.isIOS) {
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  /// 🔹 SAFE FCM init (FIXES YOUR ERROR)
  Future<void> _initFCMSafely() async {
    if (Platform.isIOS) {
      // iOS simulator NEVER gets APNs token
      final apnsToken = await FirebaseMessaging.instance.getAPNSToken();

      if (apnsToken == null) {
        print("⚠️ APNs token not available yet (real device required)");
        return;
      }

      print("📱 APNs Token: $apnsToken");
    }

    final fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken != null) {
      print("🔥 FCM Token: $fcmToken");
    }
  }

  @override
  Widget build(BuildContext context) {
    final token = MySharedPreferences.getString("token");

    return ScreenUtilInit(
      designSize: MediaQuery.of(context).size,
      child: GetMaterialApp(
        translations: AppTranslations(),
        locale: Get.find<LanguageController>().locale,
        fallbackLocale: const Locale('en', 'US'),
        debugShowCheckedModeBanner: false,
        home: token != null && token.isNotEmpty
            ? BottomNavScreen()
            : SplashScreen(),
      ),
    );
  }
}
