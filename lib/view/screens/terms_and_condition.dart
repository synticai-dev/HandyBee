import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';

class TermsAndConditionScreen extends StatefulWidget {
  const TermsAndConditionScreen({super.key});

  @override
  State<TermsAndConditionScreen> createState() => _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  final AuthContollers authContollers = Get.find();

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
                    Expanded(flex: 3, child: ArrowBackButton(backgroundColor: Colors.white)),
                    Expanded(
                      flex: 5,
                      child: Text(
                        "Terms & Conditions",
                        style: AppTextStyles.boldTextStyle().copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              /// Body
              Expanded(
                child: Container(
                  width: size.width,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "📘 Handy Bee – Terms of Service",
                            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 18, color: AppColors.blueColor),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Effective Date: June 1, 2026\n"
                          "Company: Handy Bee by Nexora Pvt. Ltd.\n"
                          "Website: https://gethandybee.com\n"
                          "Contact: support@gethandybee.com",
                          style: TextStyle(fontSize: 14, height: 1.5),
                        ),
                        const SizedBox(height: 20),

                        _buildSection("1. Acceptance of Terms", "By downloading or using Handy Bee, you agree to these Terms of Service. If you do not agree, do not use the platform."),
                        _buildSection("2. Eligibility", "Users must be at least 18 years old and legally capable of entering binding contracts under Nepali law."),
                        _buildSection("3. Services Provided", "Handy Bee connects customers with verified independent technicians for repair, installation, and maintenance tasks. Handy Bee acts only as a facilitator and not as an employer or guarantor of service outcomes."),
                        _buildSection("4. Account Creation & Security", "Users must provide accurate information and maintain account security. Sharing credentials may lead to suspension."),
                        _buildSection("5. User Responsibilities", "Use the app lawfully. Treat technicians respectfully. Pay promptly for bookings. Do not bypass Handy Bee to hire privately."),
                        _buildSection("6. Platform Rules & Restrictions", "Users must not upload false information, harass others, or reverse-engineer the app."),
                        _buildSection("7. Service Completion & Payments", "Jobs are marked complete only after confirmation by both customer and technician. Payments are processed via the Handy Bee wallet and partner gateways."),
                        _buildSection("8. Liability & Disclaimer", "Handy Bee is not liable for damages arising from user-technician interactions except as required by law. Technicians are independent contractors."),
                        _buildSection("9. Suspension & Termination", "Handy Bee may suspend accounts for policy breaches or fraudulent activity."),
                        _buildSection("10. Governing Law", "These Terms are governed by the laws of Nepal, subject to GDPR compliance for EU/UK users."),
                        _buildSection("11. Contact", "support@gethandybee.com for general support\nprivacy@gethandybee.com for privacy-related inquiries."),

                        const SizedBox(height: 20),
                        Text(
                          "(Refer to the Handy Bee Policy Book – June 2026 Edition for additional sections on Refund & Cancellation, Dispute Resolution, Payment Policy, and Technician Agreement.)",
                          style: TextStyle(fontSize: 13, color: Colors.grey[700], fontStyle: FontStyle.italic, height: 1.5),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget for section heading + text
  Widget _buildSection(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 15.5, color: Colors.black87, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
      ),
    );
  }
}
