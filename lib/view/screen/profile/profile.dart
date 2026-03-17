// import 'package:caremate/controller/profile_Controller.dart';
// import 'package:caremate/core/constant/color.dart';
// import 'package:caremate/view/screen/profile/LabReportpage.dart';
// import 'package:caremate/view/screen/profile/XRayReportPage.dart';
// import 'package:caremate/view/widgets/profile/logout.dart';
// import 'package:caremate/view/widgets/profile/setting_Switch.dart';
// import 'package:caremate/view/widgets/profile/Med_Info_item.dart';
// import 'package:caremate/view/widgets/profile/record_tile.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

// class Profile extends StatelessWidget {
//   Profile({super.key});
//   final controller = Get.put(ProfileController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         color: AppColor.background1,
//         child: ListView(
//           children: [
//             Card(
//               margin: EdgeInsets.all(15),
//               elevation: 4,
//               shadowColor: Colors.black12,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               color: Colors.white,
//               child: Column(
//                 children: [
//                   Obx(() {
//                     return CircleAvatar(
//                       radius: 50,
//                       backgroundColor: Colors.blue.shade100,
//                       child: CircleAvatar(
//                         radius: 45,
//                         backgroundImage: controller.imageUrl.value.isNotEmpty
//                             ? NetworkImage(controller.imageUrl.value)
//                             : null,
//                         backgroundColor: Colors.blue,
//                         child: controller.imageUrl.value.isEmpty
//                             ? Text(
//                                 controller.name.value[0].toUpperCase(),
//                                 style: const TextStyle(
//                                   fontSize: 32,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.white,
//                                 ),
//                               )
//                             : null,
//                       ),
//                     );
//                   }),

//                   const SizedBox(height: 12),

//                   Obx(
//                     () => Text(
//                       controller.name.value,
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 4),

//                   Obx(
//                     () => Text(
//                       controller.email.value,
//                       style: const TextStyle(color: Colors.grey, fontSize: 14),
//                     ),
//                   ),

//                   const SizedBox(height: 12),

//                   OutlinedButton.icon(
//                     onPressed: () {
//                       // افتح صفحة Edit Profile
//                     },
//                     icon: const Icon(Icons.edit),
//                     label: const Text("Edit Profile"),
//                     style: OutlinedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Card(
//               margin: EdgeInsets.all(15),
//               elevation: 4,
//               shadowColor: Colors.black12,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               color: Colors.white,
//               child: Container(
//                 margin: EdgeInsets.all(10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       "🩺 Medical Information",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 16),

//                     medicalInfoItem(
//                       icon: Icons.bloodtype,
//                       title: "Blood Type",
//                       value: "O+",
//                     ),

//                     const SizedBox(height: 12),

//                     medicalInfoItem(
//                       icon: Icons.cake,
//                       title: "Age",
//                       value: "23 Years",
//                     ),

//                     const SizedBox(height: 12),

//                     medicalInfoItem(
//                       icon: Icons.person,
//                       title: "Gender",
//                       value: "Male",
//                     ),

//                     const SizedBox(height: 12),

//                     medicalInfoItem(
//                       icon: Icons.medical_information,
//                       title: "Chronic Disease",
//                       value: "None",
//                     ),

//                     const SizedBox(height: 12),

//                     medicalInfoItem(
//                       icon: Icons.warning_amber_rounded,
//                       title: "Allergies",
//                       value: "Penicillin",
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Card(
//               margin: EdgeInsets.all(15),
//               elevation: 4,
//               shadowColor: Colors.black12,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               color: Colors.white,
//               child: Container(
//                 margin: EdgeInsets.all(10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Title
//                     Row(
//                       children: const [
//                         Icon(Icons.folder_open, color: Colors.blue),
//                         SizedBox(width: 8),
//                         Text(
//                           "My Records",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 15),

//                     RecordTile(
//                       icon: Icons.science,
//                       title: "Lab Tests",
//                       onTap: () {
//                         Get.to(() => const LabTestsPage());
//                       },
//                     ),

//                     RecordTile(
//                       icon: Icons.medical_services,
//                       title: "X-Ray Reports",
//                       onTap: () {
//                         Get.to(() => const XRayReportsPage());
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Card(
//               margin: EdgeInsets.all(15),
//               elevation: 4,
//               shadowColor: Colors.black12,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               color: Colors.white,
//               child: Container(
//                 margin: EdgeInsets.all(10),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Title
//                     Row(
//                       children: const [
//                         Icon(Icons.settings, color: Colors.blue),
//                         SizedBox(width: 8),
//                         Text(
//                           "Settings",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 15),

//                     // Notifications
//                     SettingsSwitchTile(
//                       icon: Icons.notifications,
//                       title: "Notifications",
//                     ),

//                     // Dark Mode
//                     SettingsSwitchTile(
//                       icon: Icons.dark_mode,
//                       title: "Dark Mode",
//                     ),

//                     const Divider(),

//                     // Logout
//                     SettingsTile(
//                       icon: Icons.logout,
//                       title: "Logout",
//                       isDanger: true,
//                       onTap: () {
//                         Get.offAllNamed("/login");
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:caremate/controller/profile_Controller.dart';
import 'package:caremate/view/widgets/profile/logout_tile.dart';
import 'package:caremate/view/widgets/profile/profile_header.dart';
import 'package:caremate/view/widgets/profile/profile_info_tile.dart';
import 'package:caremate/view/widgets/profile/profile_section_title.dart';
import 'package:caremate/view/widgets/profile/profile_settings_tile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Profile extends StatelessWidget {
  Profile({super.key});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F6FA),

      appBar: AppBar(title: const Text("Profile"), centerTitle: true),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            /// Profile Header
            const ProfileHeader(),

            /// PERSONAL INFO
            const ProfileSectionTitle(title: "Personal Information"),

            Obx(
              () => ProfileInfoTile(
                title: "Phone",
                value: controller.phone.value,
                icon: Icons.phone,
              ),
            ),

            Obx(
              () => ProfileInfoTile(
                title: "Age",
                value: controller.age.value,
                icon: Icons.cake,
              ),
            ),

            Obx(
              () => ProfileInfoTile(
                title: "Gender",
                value: controller.gender.value,
                icon: Icons.person,
              ),
            ),

            /// MEDICAL INFO
            // const ProfileSectionTitle(title: "Medical Information"),

            /// SETTINGS
            const ProfileSectionTitle(title: "Settings"),

            ProfileSettingsTile(
              title: "Notifications",
              icon: Icons.notifications,
              isSwitch: true,
              value: controller.notificationsEnabled.value,
              onChanged: (value) {
                controller.notificationsEnabled.value = value;
              },
            ),

            Obx(
              () => ProfileSettingsTile(
                title: "Dark Mode",
                icon: Icons.dark_mode,
                isSwitch: true,
                value: controller.darkMode.value,
                onChanged: (value) {
                  controller.darkMode.value = value;

                  if (value) {
                    Get.changeThemeMode(ThemeMode.dark);
                  } else {
                    Get.changeThemeMode(ThemeMode.light);
                  }
                },
              ),
            ),

            ProfileSettingsTile(
              title: "Language",
              icon: Icons.language,
              onTap: () {},
            ),

            const SizedBox(height: 10),

            /// LOGOUT
            const LogoutTile(),
          ],
        );
      }),
    );
  }
}
