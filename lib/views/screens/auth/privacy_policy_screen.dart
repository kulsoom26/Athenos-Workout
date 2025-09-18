import 'package:bo_sand/views/screens/auth/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_header.dart';

class PrivacyPolicyScreen extends GetView<RegisterController> {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      appBar: const CustomAppBar(
        title: 'Privacy Policy',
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
                   
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('Effective Date: 27-10-2024',
                        style: AppStyles.inputTextStyle()
                            .copyWith(fontSize: 15.sp, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'This Privacy Notice for Athenos ("we," "us," or "our") describes how and why we might access, collect, store, use, and/or share ("process") your personal information when you use our services ("Services"), including when you:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Download and use our mobile application (Athenos) or any other application of ours that links to this Privacy Notice.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(height: getHeight(5)),
                    Text(
                      '\u2022 Use workout programs with a personal weight trainer and various calculators.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(height: getHeight(5)),
                    Text(
                      '\u2022 Engage with us in other related ways, including any sales, marketing, or events.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text('Questions or Concerns?',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Reading this Privacy Notice will help you understand your privacy rights and choices. We are responsible for making decisions about how your personal information is processed. If you do not agree with our policies and practices, please do not use our Services. If you still have any questions or concerns, please contact us at athenos@athenos.app',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text('SUMMARY OF KEY POINTS',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 17.sp, fontWeight: FontWeight.bold, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'This summary provides key points from our Privacy Notice, but you can find out more details about any of these topics by clicking the link following each key point or by using our table of contents below to find the section you are looking for.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text(
                      '\u2022 What personal information do we process?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'When you visit, use, or navigate our Services, we may process personal information depending on how you interact with us and the Services, the choices you make, and the products and features you use. Learn more about personal information you disclose to us.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Do we process any sensitive personal information?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'Some of the information may be considered "special" or "sensitive" in certain jurisdictions, for example, your racial or ethnic origins, sexual orientation, and religious beliefs. We do not process sensitive personal information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Do we collect any information from third parties?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'We do not collect any information from third parties.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 How do we process your information?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'We process your information to provide, improve, and administer our Services, communicate with you, for security and fraud prevention, and to comply with law. We may also process your information for other purposes with your consent. Learn more about how we process your information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 In what situations and with which types of parties do we share personal information?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          color: kWhiteColor,fontSize: 15.sp, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'We may share information in specific situations and with specific categories of third parties. Learn more about when and with whom we share your personal information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 How do we keep your information safe?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'We have adequate organizational and technical processes and procedures in place to protect your personal information. However, no electronic transmission over the internet or information storage technology can be guaranteed to be 100% secure. Learn more about how we keep your information safe.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 What are your rights?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'Depending on where you are located geographically, applicable privacy law may mean you have certain rights regarding your personal information. Learn more about your privacy rights.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 How do you exercise your rights?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'The easiest way to exercise your rights is by submitting a data subject access request or by contacting us. We will consider and act upon any request in accordance with applicable data protection laws.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text(
                      '\u2022 Want to learn more about what we do with any information we collect?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    Text(
                      'Review the Privacy Notice in full.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(50),
                    ),
                    Text(
                      '1. WHAT INFORMATION DO WE COLLECT?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      'Personal Information You Disclose to Us',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'In Short: We collect personal information that you provide to us. We collect personal information that you voluntarily provide to us when you register on the Services, express an interest in obtaining information about us or our products and Services, participate in activities on the Services, or otherwise contact us.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Personal Information Provided by You:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'The personal information that we collect depends on the context of your interactions with us and the Services, the choices you make, and the products and features you use. The personal information we collect may include the following:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Names',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Email addresses',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Usernames',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Passwords',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Contact or authentication data',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Billing addresses',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Debit\\credit card numbers',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Your height, weight and age',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Your Pulse',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Your workout details',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Sensitive Information',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We do not process sensitive information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Payment Data',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We may collect the data necessary to process your payment if you choose to make purchases, such as your payment instrument number and the security code associated with your payment instrument. All payment data is handled and stored by Apple Pay, Google Payment, Google Pay, and Stripe. You may find their privacy notice link(s) here: Apple Privacy Notice, Google Payment Privacy Notice, Google Pay Policy, Stripe Privacy.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Social Media Login Data',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We may provide you with the option to register with us using your existing social media account details, like your Google account, Facebook, X, or other social media account. If you choose to register in this way, we will collect certain profile information about you from the social media provider, as described in the section called "HOW DO WE HANDLE YOUR SOCIAL LOGINS?" below.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Application Data',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'If you use our application(s), we also may collect the following information if you choose to provide us with access or permission:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Geolocation Information:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "We may request access or permission to track location-based information from your mobile device, either continuously or while you are using our mobile application(s), to provide certain location-based services. If you wish to change our access or permissions, you may do so in your device's settings.",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Mobile Device Data:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "We automatically collect device information (such as your mobile device ID, model, and manufacturer), operating system, version information, and system configuration information, device and application identification numbers, browser type and version, hardware model, Internet service provider and/or mobile carrier, and Internet Protocol (IP) address (or proxy server). If you are using our application(s), we may also collect information about the phone network associated with your mobile device, your mobile device’s operating system or platform, the type of mobile device you use, your mobile device’s unique device ID, and information about the features of our application(s) you accessed.",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Push Notifications:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "We may request to send you push notifications regarding your account or certain features of the application(s). If you wish to opt out from receiving these types of communications, you may turn them off in your device's settings. This information is primarily needed to maintain the security and operation of our application(s), for troubleshooting, and for our internal analytics and reporting purposes. All personal information that you provide to us must be true, complete, and accurate, and you must notify us of any changes to such personal information.",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Information Automatically Collected',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'In Short: Some information — such as your Internet Protocol (IP) address and/or browser and device characteristics — is collected automatically when you visit our Services. We automatically collect certain information when you visit, use, or navigate the Services. This information does not reveal your specific identity (like your name or contact information) but may include device and usage information, such as your IP address, browser and device characteristics, operating system, language preferences, referring URLs, device name, country, location, information about how and when you use our Services, and other technical information. This information is primarily needed to maintain the security and operation of our Services and for our internal analytics and reporting purposes. The information we collect includes:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Log and Usage Data:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "Log and usage data is service-related, diagnostic, usage, and performance information our servers automatically collect when you access or use our Services and which we record in log files. Depending on how you interact with us, this log data may include your IP address, device information, browser type, and settings and information about your activity in the Services (such as the date/time stamps associated with your usage, pages and files viewed, searches, and other actions you take such as which features you use), device event information (such as system activity, error reports (sometimes called \"crash dumps\"), and hardware settings).",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Device Data:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "We collect device data such as information about your computer, phone, tablet, or other devices you use to access the Services. Depending on the device used, this device data may include information such as your IP address (or proxy server), device and application identification numbers, location, browser type, hardware model, Internet service provider and/or mobile carrier, operating system, and system configuration information.",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    RichText(
                      text: TextSpan(
                          text: "\u2022  Location Data:",
                          style: AppStyles.inputTextStyle().copyWith(
                              fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                          children: [
                            WidgetSpan(
                                child: Text(
                              "We collect location data such as information about your device's location, which can be either precise or imprecise.",
                              style: AppStyles.inputTextStyle().copyWith(
                                fontSize: 15.sp, color: kWhiteColor
                              ),
                            )),
                          ]),
                    ),
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text(
                      'Privacy Policy',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      '1. Information Processing',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'When we have no ongoing legitimate business need to process your personal information, we will either delete or anonymize such information. If deletion is not possible (e.g., because your personal information is stored in backup archives), we will securely store your information and isolate it from any further processing until deletion is possible.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '2. Information Security',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      'How Do We Keep Your Information Safe?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We aim to protect your personal information through organizational and technical security measures. Despite our safeguards, no electronic transmission over the Internet or information storage technology can be guaranteed to be 100% secure. Therefore, we cannot guarantee that unauthorized parties will not be able to collect, access, steal, or modify your information. The transmission of personal information to and from our Services is at your own risk, and you should only access the Services within a secure environment.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '3. Collection from Minors',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      'Do We Collect Information from Minors?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We do not knowingly collect data from or market to children under 18 years of age. By using our Services, you represent that you are at least 18 or that you are the parent or guardian of a minor and consent to their use of the Services. If we learn that personal information from users under 18 has been collected, we will deactivate the account and take reasonable measures to delete such data. If you become aware of any data collected from children under age 18, please contact us at athenos@athenos.app',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '4. Privacy Rights',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(5),
                    ),
                    Text(
                      'What Are Your Privacy Rights?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Depending on your state of residence in the US or regions like the EEA, UK, Switzerland, and Canada, you have rights that allow you greater access to and control over your personal information. You may review, change, or terminate your account at any time. Your rights may include:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      '\u2022 Requesting access and obtaining a copy of your personal information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Requesting rectification or erasure of your data.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Restricting the processing of your information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Data portability, if applicable.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    Text(
                      '\u2022 Not being subject to automated decision-making.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'You can make such requests using the contact details provided in the section "How Can You Contact Us About This Notice?" below. If you believe we are unlawfully processing your information, you can complain to your local data protection authority.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Withdrawing Your Consent',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'If we rely on your consent to process your personal information, you have the right to withdraw your consent at any time. This does not affect the lawfulness of processing before its withdrawal.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Opting Out of Marketing Communications',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'You can unsubscribe from marketing communications at any time by clicking the unsubscribe link in our emails or contacting us. However, we may still communicate with you for service-related purposes.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '5. Account Information',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'To review or change your account information or terminate your account, you can log in to your account settings. Upon your request to terminate your account, we will deactivate or delete your account and information from our active databases, although we may retain some information to prevent fraud and comply with legal requirements.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '6. Do-Not-Track Features',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Controls for Do-Not-Track Features',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Most web browsers and some mobile operating systems include a Do-Not-Track ("DNT") feature. At this time, we do not respond to DNT signals as no uniform standard for recognizing DNT signals has been finalized.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      '7. Privacy Rights for US Residents',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'Do United States Residents Have Specific Privacy Rights?',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'If you reside in specific states like California, Colorado, or Virginia, you may have the right to request access to and receive details about your personal information, correct inaccuracies, or request deletion of your data. More information about your rights is provided below.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text(
                      'Categories of Personal Information We Collect',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle().copyWith(
                          fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We have collected the following categories of personal information in the past twelve months:',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Table(
                      border: TableBorder.all(color: kWhiteColor, width: 1),
                      columnWidths: const <int, TableColumnWidth>{
                        0: FractionColumnWidth(0.3),
                        1: FractionColumnWidth(0.45),
                        2: FractionColumnWidth(0.25),
                      },
                      defaultVerticalAlignment:
                          TableCellVerticalAlignment.middle,
                      children: [
                        TableRow(
                          children: [
                            _buildTableCell("Category", isHeader: true),
                            _buildTableCell("Examples", isHeader: true),
                            _buildTableCell("Collected", isHeader: true),
                          ],
                        ),
                        _buildTableRow(
                            "Identifiers",
                            "Contact details, unique personal identifiers",
                            "NO"),
                        _buildTableRow(
                            "Personal Information (California Customer Records statute)",
                            "Name, contact information, employment history",
                            "NO"),
                        _buildTableRow("Protected Classification",
                            "Gender, age, race", "NO"),
                        _buildTableRow("Commercial Information",
                            "Transaction details", "NO"),
                        _buildTableRow(
                            "Biometric Information", "Fingerprints", "NO"),
                        _buildTableRow(
                            "Internet Activity", "Browsing history", "NO"),
                        _buildTableRow(
                            "Geolocation Data", "Device location", "NO"),
                        _buildTableRow("Audio/Similar Information",
                            "Images, recordings", "NO"),
                        _buildTableRow("Employment-related Information",
                            "Business contact details", "NO"),
                        _buildTableRow(
                            "Education Information", "Student records", "NO"),
                        _buildTableRow(
                            "Inferences", "User preferences", "NO"),
                        _buildTableRow(
                            "Sensitive Personal Information", "", "NO"),
                      ],
                    ),
                    
                    SizedBox(
                      height: getHeight(30),
                    ),
                    Text('8. Use and Sharing of Personal Information',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We may disclose your personal information to service providers under written contracts and may use it for internal research and development. We have not sold or shared any personal information for business or commercial purposes in the past twelve months.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('9. Exercising Your Rights',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'To exercise your rights, you can contact us at athenos@athenos.app. If you wish, you may designate an authorized agent to make a request on your behalf, but we may require proof of their authorization.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('10. Appeal Process',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'If we decline your request, you may appeal our decision by emailing us. We will inform you in writing of any actions taken in response to the appeal.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('11. California "Shine The Light" Law',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'California residents can request information about categories of personal information disclosed to third parties for direct marketing purposes.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('12. Specific Privacy Rights in Other Regions',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text('Australia and New Zealand',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We collect and process personal information under Australia’s Privacy Act 1988 and New Zealand\'s Privacy Act 2020. You have the right to request access to or correction of your personal information.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('13. Updates to This Notice',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'We may update this Privacy Notice as necessary. The updated version will be indicated by an updated "Revised" date. Material changes may be communicated through a notice or directly.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('14. Contact Us',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'If you have questions or comments about this notice, email us at athenos@athenos.app',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Text('15. Reviewing, Updating, or Deleting Data',
                        style: AppStyles.inputTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w800, color: kWhiteColor)),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Text(
                      'You may request access to the personal information we collect, details about its processing, correct inaccuracies, or delete your personal information. To make a request, please submit a data subject access request.',
                      textAlign: TextAlign.justify,
                      style: AppStyles.inputTextStyle()
                          .copyWith(fontSize: 15.sp, color: kWhiteColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: getHeight(20),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  TableRow _buildTableRow(String category, String examples, String collected) {
    return TableRow(
      children: [
        _buildTableCell(category),
        _buildTableCell(examples),
        _buildTableCell(collected),
      ],
    );
  }

  Widget _buildTableCell(String content, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(content,
          style: AppStyles.inputTextStyle().copyWith(

              fontSize: isHeader ? 14.sp : 13.sp,
              fontWeight: isHeader ? FontWeight.w800 : FontWeight.normal, color: kWhiteColor)),
    );
  }
}
