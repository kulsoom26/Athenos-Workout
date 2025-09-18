import 'package:bo_sand/views/screens/auth/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_header.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TermsConditionsScreen extends GetView<RegisterController> {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      appBar: const CustomAppBar(
        title: 'Terms of Use',
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: getHeight(5),
                    ),
                    // Center(
                    //   child: Text(
                    //     'ATHENOS TERMS OF USE',
                    //     style: AppStyles.logoTextStyle().copyWith(
                    //         color: kWhiteColor,
                    //         fontSize: 20.sp,
                    //         fontWeight: FontWeight.w800),
                    //   ),
                    // ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Center(
                      child: Text('Last Updated: 27-10-2024',
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Welcome to Athenos! These Terms of Use ("Terms") apply to your use of the Athenos mobile application and any related services ("Services"). By accessing or using the Services, you agree to comply with and be bound by these Terms. Please read them carefully.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('1. Acceptance of Terms',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'By accessing, downloading, or using the Services, you accept these Terms and agree to comply with all applicable laws and regulations. If you do not agree with these Terms, do not use our Services.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('2. Eligibility',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'You must be at least 18 years old to use the Services. By using the Services, you represent and warrant that you meet this requirement.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('3. Services Provided',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                          text:
                              "Athenos offers access to a range of workout, fitness, and wellness programs, including specialized wellness programs like the",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Migraine Wellness Program",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              " and ",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "Heart Health & Wellness Program,",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "which have been developed based on user feedback. We also offer a protein calculator to estimate daily protein intake. ",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      'Important Disclaimers:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022 The ",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Migraine Wellness Program",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              " and ",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "Heart Health & Wellness Program,",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "programs are based on user feedback but are not a substitute for medical advice. Consult with your healthcare provider before starting any new wellness program.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(height: getHeight(10)),
                    Text(
                      '\u2022 Our protein calculator provides estimated daily protein intake, which may differ from recommendations provided by national health organizations. Users are encouraged to refer to their country’s health guidelines for personalized advice.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(height: getHeight(10)),
                    Text(
                      '\u2022 All exercises, particularly heavy lifting, involve inherent risks. Use the Services at your own risk and consult with a professional before engaging in strenuous activities.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('4. User Responsibilities',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'As a user, you agree to:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Use the Services responsibly and for personal, non-commercial purposes.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(height: getHeight(10)),
                    Text(
                      '\u2022 Consult a healthcare provider before beginning any fitness program, especially if you have existing health concerns.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(height: getHeight(10)),
                    Text(
                      '\u2022 Assume full responsibility for your physical safety and well-being when engaging in workout activities offered through the Services.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('5. User Generated Contributions',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Our Services do not allow for direct posting or submission of content by users. However, we may gather feedback or suggestions you voluntarily provide. By submitting feedback, you grant us permission to use it to improve the Services without compensation to you. We do not claim ownership over your feedback.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('6. Privacy Policy',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                          text:
                              "Your privacy is important to us. Please review our",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              " Privacy Policy/Notice,",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "which outlines our practices concerning data collection, use, and sharing. By using the Services, you acknowledge that you have read and understand our Privacy Policy/Notice and agree to its terms.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('7. Intellectual Property Rights',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'All content, including text, graphics, logos, icons, images, audio clips, video clips, and software, is the property of Athenos or our licensors. You are granted a limited, non-exclusive, non-transferable, and revocable license to use the Services for personal use only. You agree not to reproduce, distribute, modify, or create derivative works based on the Services without our explicit permission.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text(
                          '8. Service Modifications and Interruptions',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'We reserve the right to modify, update, or discontinue the Services or any part thereof at any time without notice. While we aim to maintain the availability of our Services, we cannot guarantee uninterrupted access and will not be liable for any disruption, delay, or inaccessibility.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('9. Service Payment and Subscription Terms',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "1.    ",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Third-Party Payment Processing:",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "All payments for subscriptions and purchases within the app are processed through third-party payment providers. By using these services, you agree to their terms of service and privacy policies. Athenos does not handle or store payment information directly.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "2.    ",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Subscription Management:",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "Subscription management, including cancellations, must be done through the payment provider you selected (e.g., App Store, Google Play, etc.). Please refer to your payment provider's guidelines for information on cancellation procedures, refunds, and recurring charges.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "3.    ",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Refunds and Disputes:",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "Refunds and disputes are subject to the policies of the payment provider. Athenos does not issue refunds directly. Please contact your payment provider for any inquiries.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('10. Governing Law and Jurisdiction',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      text: TextSpan(
                          text:
                              "These Terms shall be governed by Danish law. You agree to submit to the exclusive jurisdiction of the courts located in",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              " Jutland, Denmark, ",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                            WidgetSpan(
                                child: Text(
                              "for the resolution of any disputes arising under these Terms.",
                              style: AppStyles.inputTextStyle()
                                  .copyWith(fontSize: 15.sp, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('11. Dispute Resolution',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Informal Negotiation',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                          text:
                              "Before initiating any formal dispute resolution, both parties agree to make a good-faith effort to resolve the dispute through informal negotiations for a period of",
                          style: AppStyles.inputTextStyle()
                              .copyWith(fontSize: 15.sp, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "60 days.",
                              style: AppStyles.inputTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w600, color: kWhiteColor),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Arbitration',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text:
                            "If a dispute cannot be resolved informally, it shall be resolved by binding arbitration with the Danish Court. The arbitration will be conducted in Danish and governed by Danish substantive law.",
                        style: AppStyles.inputTextStyle()
                            .copyWith(fontSize: 15.sp, color: kWhiteColor),
                      ),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Exceptions',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    RichText(
                      textAlign: TextAlign.justify,
                      text: TextSpan(
                        text:
                            "The following disputes are not subject to informal negotiations or arbitration: (1) disputes involving intellectual property rights; (2) claims related to unauthorized use or privacy invasions; and (3) claims for injunctive relief.",
                        style: AppStyles.inputTextStyle()
                            .copyWith(fontSize: 15.sp, color: kWhiteColor),
                      ),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('12. Disclaimer of Warranties',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'The Services are provided on an "as-is" and "as-available" basis, without warranties of any kind, either express or implied. We disclaim all warranties, including but not limited to, implied warranties of merchantability, fitness for a particular purpose, and non-infringement. We do not warrant that the Services will be error-free or uninterrupted, nor do we warrant the accuracy or completeness of the Services\' content.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('13. Limitations of Liability',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'To the fullest extent permitted by law, Athenos, its directors, employees, or agents, will not be liable for any indirect, consequential, exemplary, incidental, or punitive damages, including lost profit, lost data, or other losses arising from your use of the Services, even if advised of such possibilities.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('14. Indemnification',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'You agree to indemnify, defend, and hold harmless Athenos, its affiliates, and their respective officers, agents, and employees, from any claims, damages, or demands arising out of your use of the Services or violation of these Terms.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('15. Data Management',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'While we regularly back up data to ensure smooth functioning of the Services, you are solely responsible for maintaining your data. We are not liable for any loss or corruption of data transmitted through the Services.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('16. Electronic Communications',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'By using the Services, you consent to receive electronic communications and agree that electronic agreements, notices, and other communications satisfy any legal requirements that such communications be in writing. You also agree to use electronic signatures for all transactions with Athenos.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('17. Miscellaneous',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'These Terms and any policies or rules posted by us constitute the entire agreement between you and Athenos regarding your use of the Services. Any failure by us to enforce a right or provision in these Terms shall not be deemed a waiver. These Terms operate to the fullest extent permissible by law.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Center(
                      child: Text('18. Contact Us',
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'For questions or complaints regarding the Services, please contact us at athenos@athenos.app or through our support section in the app.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(20),)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
