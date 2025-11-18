import 'dart:async';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:handy_bee_app/controllers/apis/auth_apis.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/getxControllers/language_controller.dart';
import 'package:handy_bee_app/controllers/utills/my_shared_preference.dart';
import 'package:handy_bee_app/localization/translation_service.dart';
import 'package:handy_bee_app/view/screens/all_jobs_screen.dart';
import 'package:handy_bee_app/view/screens/all_technicians_screen.dart';
import 'package:handy_bee_app/view/screens/apply_for_job.dart';
import 'package:handy_bee_app/view/screens/bottom_nav_screen.dart';
import 'package:handy_bee_app/view/screens/delete_account_screen.dart';
import 'package:handy_bee_app/view/screens/job_details.dart';
import 'package:handy_bee_app/view/screens/job_screen.dart';
import 'package:handy_bee_app/view/screens/booking_screen.dart';
import 'package:handy_bee_app/view/screens/choose_account_screen.dart';

import 'package:handy_bee_app/view/screens/home_screen.dart';
import 'package:handy_bee_app/view/screens/language_screen.dart';
import 'package:handy_bee_app/view/screens/login_screen.dart';
import 'package:handy_bee_app/view/screens/my_promotions.dart';
import 'package:handy_bee_app/view/screens/my_task_screen.dart';
import 'package:handy_bee_app/view/screens/notifiation_screen.dart';
import 'package:handy_bee_app/view/screens/payment_confirmation_screens/payment_confirmation_screen.dart';
import 'package:handy_bee_app/view/screens/payment_confirmation_screens/payment_successful_screen.dart';
import 'package:handy_bee_app/view/screens/payment_method.dart';
import 'package:handy_bee_app/view/screens/post_job_screen.dart';
import 'package:handy_bee_app/view/screens/privacy_policy.dart';
import 'package:handy_bee_app/view/screens/profile_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:handy_bee_app/view/screens/splash_screen.dart';
import 'package:handy_bee_app/view/screens/support_screen.dart';
import 'package:handy_bee_app/view/screens/technian_profile_screen.dart';
import 'package:handy_bee_app/view/screens/technician_homescreen.dart';
import 'package:handy_bee_app/view/screens/terms_and_condition.dart';
import 'package:handy_bee_app/view/screens/update_technician_job_status.dart';
import 'package:handy_bee_app/view/screens/upload_task_screen.dart';
import 'package:handy_bee_app/view/screens/view_status_screen.dart';
import 'package:permission_handler/permission_handler.dart';

import 'view/screens/chat/chat_conversation.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("📩 Background message received: ${message.messageId}");
}

/// Local notifications setup
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel channel = AndroidNotificationChannel('default_channel_id', 'Default Notifications', description: 'This channel is used for default notifications.', importance: Importance.high);

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await Firebase.initializeApp();
      await MySharedPreferences.init();

      final languageController = Get.put(LanguageController());

      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/launcher_icon');
      const DarwinInitializationSettings iosSettings = DarwinInitializationSettings();

      final InitializationSettings initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);

      await flutterLocalNotificationsPlugin.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
          print("🔔 Notification tapped (local): ${response.payload}");
          Get.to(() => AllNotificationsScreen());
        },
      );

      await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);

      runApp(MyApp(languageController));
    },
    (error, stack) {
      print('🔥 Uncaught Error: $error');
      print(stack);
    },
  );
}

class MyApp extends StatefulWidget {
  final LanguageController languageController;

  MyApp(this.languageController, {super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AuthContollers authContollers = Get.put(AuthContollers());

  @override
  void initState() {
    _setupFCM();
    authContollers.skillsController();
    authContollers.categoriesController();
    super.initState();
  }

  void _setupFCM() async {
    await _requestNotificationPermission();
    await _initFCM();

    // Handle notifications in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      final android = message.notification?.android;

      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(channel.id, channel.name, channelDescription: channel.description, icon: '@mipmap/launcher_icon', importance: Importance.high, priority: Priority.high, showWhen: true),
          ),
        );
      }
    });

    // App opened from terminated
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        print("🚀 App opened from terminated: ${message.messageId}");
        Future.delayed(Duration.zero, () {
          Get.to(() => AllNotificationsScreen());
        });
      }
    });

    // App opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("📲 Notification tapped (background): ${message.messageId}");
      Get.to(() => AllNotificationsScreen());
    });

    // Token refreshed
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      print("🔄 Refreshed FCM Token: $newToken");
    });
  }

  Future<void> _requestNotificationPermission() async {
    final messaging = FirebaseMessaging.instance;

    if (Platform.isAndroid) {
      final status = await Permission.notification.status;
      if (status.isDenied || status.isRestricted || status.isPermanentlyDenied) {
        final result = await Permission.notification.request();
        if (!result.isGranted) {
          print("❌ Android Notification permission denied");
        }
      } else {
        print("✅ Android Notification permission granted");
      }
    } else if (Platform.isIOS) {
      final settings = await messaging.requestPermission(alert: true, badge: true, sound: true);
      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print("✅ iOS Notification permission granted");
      } else {
        print("❌ iOS Notification permission denied");
      }
    }
  }

  Future<void> _initFCM() async {
    final fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken != null) {
      print("🔥 FCM Token: $fcmToken");
    } else {
      print("⚠️ Failed to get FCM Token");
    }
  }

  @override
  Widget build(BuildContext context) {
    final token = MySharedPreferences.getString("token"); // note: key should be in quotes

    final size = MediaQuery.of(context).size;

    return ScreenUtilInit(
      designSize: Size(size.width, size.height),
      child: GetMaterialApp(
        translations: AppTranslations(),
        locale: widget.languageController.locale, // load saved locale
        fallbackLocale: const Locale('en', 'US'),
        debugShowCheckedModeBanner: false,
        home: token != null && token.isNotEmpty ? BottomNavScreen() : SplashScreen(),
      ),
    );
  }
}
