// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
// import 'package:handy_bee_app/controllers/utills/app_colors.dart';
// import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
// import 'package:handy_bee_app/controllers/utills/snackbar.dart';
// import 'package:handy_bee_app/view/commonWidgets/custom-field.dart';
// import 'package:handy_bee_app/view/commonWidgets/custom_button.dart';
// import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';
// import 'package:handy_bee_app/view/commonWidgets/custom_dropdown.dart';
// import 'package:handy_bee_app/view/commonWidgets/file_preview_widget.dart';
// import 'package:handy_bee_app/view/screens/home_screen.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:intl/intl.dart';

// class UploadTaskScreen extends StatefulWidget {
//   String id;
//   UploadTaskScreen({super.key, required this.id});

//   @override
//   State<UploadTaskScreen> createState() => _UploadTaskScreenState();
// }

// class _UploadTaskScreenState extends State<UploadTaskScreen> {
//   AuthContollers authContollers = Get.find();

//   @override
//   void initState() {
//     super.initState();
//   }

//   PlatformFile? pickedFile;

//   Future<void> pickFile() async {
//     final result = await FilePicker.platform.pickFiles(type: FileType.custom, allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4', 'pdf']);
//     if (result != null) {
//       setState(() => pickedFile = result.files.first);
//     }
//   }

//   GlobalKey<FormState> _key = GlobalKey();

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Container(
//           height: size.height,
//           width: size.width,
//           color: AppColors.blueColor,
//           child: Form(
//             key: _key,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// Header
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
//                   child: Row(
//                     children: [
//                       Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
//                       Expanded(
//                         flex: 5,
//                         child: Text(
//                           "Update Status",
//                           style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Expanded(
//                   child: Container(
//                     width: size.width,
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
//                     ),
//                     padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.all(16),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CustomField(
//                                   text: "Message",
//                                   maxLine: 4,
//                                   textColor: Colors.grey,
//                                   validator: (value) {
//                                     if (value!.isEmpty) {
//                                       return "Please Enter Message";
//                                     }
//                                     return null;
//                                   },
//                                 ),

//                                 // Top Profile Card
//                                 SizedBox(height: 10),
//                                 GestureDetector(
//                                   onTap: pickFile,
//                                   child: Container(
//                                     width: double.infinity,
//                                     padding: const EdgeInsets.all(16),
//                                     decoration: BoxDecoration(color: AppColors.textFieldColor, borderRadius: BorderRadius.circular(12)),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: const [
//                                         Icon(Icons.upload_file, color: Colors.grey),
//                                         SizedBox(width: 8),
//                                         Text("Upload from Gallery", style: TextStyle(color: Colors.grey)),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 16),

//                                 // File Preview
//                                 if (pickedFile != null) Text("Selected: ${pickedFile!.name}", style: const TextStyle(fontWeight: FontWeight.w500)),

//                                 CustomButton(name: "Submit", textColor: Colors.white, onTap: () {
//                                   authContollers.updateJobStatusController(id: id, media: media, description: description, status: status)
//                                 } ,),
//                               ],
//                             ),
//                           ),

//                           /// Checkout
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
