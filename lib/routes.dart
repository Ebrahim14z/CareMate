import 'package:caremate/view/screen/Splash.dart';
import 'package:caremate/view/screen/X_ray_Page.dart';
import 'package:caremate/view/screen/auth/password%20things/forget_password.dart';
import 'package:caremate/view/screen/auth/password%20things/reset_password.dart';
import 'package:caremate/view/screen/auth/password%20things/success_pass_page.dart';
import 'package:caremate/view/screen/auth/password%20things/verified_code.dart';
import 'package:caremate/view/screen/auth/signup/succes_signup_page.dart';
import 'package:caremate/view/screen/auth/signup/verfy_code_signup.dart';
import 'package:caremate/view/screen/auth/signup/verify_waiting_page.dart';
import 'package:caremate/view/screen/chatbot.dart';
import 'package:caremate/view/screen/find_doctor.dart';
import 'package:caremate/view/screen/follow_ups_page.dart';
import 'package:caremate/view/screen/home.dart';
import 'package:caremate/view/screen/lab/lab_test.dart';
import 'package:caremate/view/screen/langage.dart';
import 'package:caremate/view/screen/auth/login_page.dart';
import 'package:caremate/view/screen/auth/signup/signup_page.dart';
import 'package:caremate/view/screen/medicine_reminder_page.dart';
import 'package:caremate/view/screen/myappointmentspage.dart';
import 'package:caremate/view/screen/onboarding.dart';
import 'package:caremate/view/screen/profile/change_pass_page.dart';
import 'package:caremate/view/screen/profile/edit_profile.dart';
import 'package:caremate/view/screen/profile/profile.dart';
import 'package:caremate/view/screen/settings_page.dart';
import 'package:caremate/view/screen/symptom/choose_eare.dart';
import 'package:caremate/view/screen/symptom/select_symptom.dart';
import 'package:caremate/view/widgets/homepage/contact_page.dart';
import 'package:caremate/view/widgets/homepage/faq_page.dart' show FaqPage;
import 'package:caremate/view/widgets/homepage/help_page.dart';
import 'package:caremate/view/widgets/homepage/privacy_policy_page.dart';
import 'package:caremate/view/widgets/homepage/terms_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => LoginPage()),
  GetPage(name: "/language", page: () => LanguagePage()),
  GetPage(name: "/login", page: () => LoginPage()),
  GetPage(
    name: "/signup",
    page: () => SignUp(),
    transition: Transition.cupertino,
  ),
  GetPage(
    name: "/homepage",
    page: () => HomePage(),
    transition: Transition.cupertino,
  ),
  GetPage(name: "/forgetpassword", page: () => ForgetPassword()),
  GetPage(name: "/verifiedcode", page: () => VerifiedCode()),
  GetPage(
    name: "/verifiedcodesignp",
    page: () => VerifiedCodesignup(),
    transition: Transition.rightToLeft,
  ),
  GetPage(name: "/resetpassword", page: () => Resetpassword()),
  GetPage(name: "/succesresetpassword", page: () => Succesresetpassword()),
  GetPage(name: "/MedicineReminderPage", page: () => PillReminderPage()),
  GetPage(
    name: "/successsignup",
    page: () => SuccesSignupPage(),
    transition: Transition.fadeIn,
  ),
  GetPage(name: "/X_rayPage", page: () => XrayScreen()),
  GetPage(name: "/Steponeselectarea", page: () => Steponeselectarea()),
  GetPage(name: "/Step2SelectSymptoms", page: () => Step2SelectSymptoms()),
  GetPage(name: "/onboarding", page: () => Onboarding()),
  GetPage(name: "/profile", page: () => Profile()),
  GetPage(name: "/lab_test", page: () => LabTest()),
  GetPage(name: "/FindDoctorPage", page: () => FindDoctorPage()),
  GetPage(name: "/chatbot", page: () => ChatPage()),
  GetPage(name: "/settings", page: () => SettingsPage()),
  GetPage(name: "/helppage", page: () => HelpPage()),
  GetPage(name: "/faqpage", page: () => FaqPage()),
  GetPage(name: "/contactpage", page: () => ContactPage()),
  GetPage(name: "/privacy&policy", page: () => PrivacyPage()),
  GetPage(name: "/terms_page", page: () => TermsPage()),
  GetPage(name: "/change_pass", page: () => ChangePasswordPage()),
  GetPage(name: "/edit_profile", page: () => EditProfilePage()),
  GetPage(name: "/follow-up", page: () => FollowUpsPage()),
  GetPage(name: "/follow-appoinment", page: () => MyAppointmentsPage()),
  // GetPage(name: "/verify-waiting", page: () => VerifyWaitingPage()),
  // GetPage(name: "/complete-profile", page: () => CompleteProfileScreen()),
];
