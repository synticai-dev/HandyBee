import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:handy_bee_app/controllers/getxControllers/auth_controllers.dart';
import 'package:handy_bee_app/controllers/utills/app_colors.dart';
import 'package:handy_bee_app/controllers/utills/app_textstyles.dart';
import 'package:handy_bee_app/view/commonWidgets/arrow_back_button.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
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
                        "Privacy Policy",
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
                            "📘 Handy Bee – Privacy Policy",
                            style: AppTextStyles.boldTextStyle().copyWith(fontSize: 18, color: AppColors.blueColor),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text("Effective Date: June 1, 2026\nContact: privacy@gethandybee.com", style: TextStyle(fontSize: 14, height: 1.5)),
                        const SizedBox(height: 20),

                        _buildSection("1. Information Collected", '''
• Personal data – name, phone, email, address  
• Device data – model, OS, location (for booking coordination)  
• Transaction data – services booked, payments made
                        '''),

                        _buildSection("2. Use of Information", '''
• To match users with technicians  
• To process payments & issue receipts  
• To improve app performance  
• To communicate updates & safety alerts
                        '''),

                        _buildSection("3. Data Sharing", '''
We share minimal data only with:  
• Verified technicians for assigned bookings  
• Payment gateways & analytics providers  
• Authorities when legally required
                        '''),

                        _buildSection("4. User Rights (GDPR compliant)", "You may request access, correction, deletion, or data portability by emailing privacy@gethandybee.com."),

                        _buildSection("5. Data Retention", "User data is retained as long as the account remains active or as required by law."),

                        _buildSection("6. Security Measures", "All data is encrypted in transit and at rest; access is restricted to authorized staff."),

                        _buildSection("7. Children’s Privacy", "Handy Bee is not intended for individuals under 18."),

                        _buildSection("8. Detailed Data Categories & Purpose", "(See policy table in the official Policy Book June 2026 Edition.)"),

                        _buildSection("9. Third-Party and SDK Disclosure", '''
Firebase Analytics, Google Maps API, Stripe / Khalti / eSewa,  
SendGrid / Mailgun, AWS / Hostinger Cloud Storage, and  
OneSignal Push Notifications are used under their respective privacy policies.
                        '''),

                        _buildSection("10. International Data Transfers", "Data may be processed on servers in Nepal, the UK, or EEA under GDPR Article 46 protections."),

                        _buildSection("11. User Rights Summary", "Access • Rectification • Erasure • Restriction • Portability • Objection"),

                        _buildSection("12. Automated Decision-Making & Profiling", "Limited automated rating averages may be used for recommendations. No fully automated decisions are made without human review."),

                        _buildSection("13. Policy Updates", '''
This policy may be updated periodically; users will be notified  
at least 7 days before changes take effect.  
The latest version is available at https://gethandybee.com/privacy.
                        '''),

                        const SizedBox(height: 20),
                        Text(
                          "(Refer to the Handy Bee Policy Book – June 2026 Edition for full details.)",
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
          Text(description.trim(), style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
      ),
    );
  }
}
