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

            // Obx(
            //   () => ProfileSettingsTile(
            //     title: "Dark Mode",
            //     icon: Icons.dark_mode,
            //     isSwitch: true,
            //     value: controller.darkMode.value,
            //     onChanged: (value) {
            //       controller.darkMode.value = value;

            //       if (value) {
            //         Get.changeThemeMode(ThemeMode.dark);
            //       } else {
            //         Get.changeThemeMode(ThemeMode.light);
            //       }
            //     },
            //   ),
            // ),

            // ProfileSettingsTile(
            //   title: "Language",
            //   icon: Icons.language,
            //   onTap: () {},
            // ),
            const SizedBox(height: 10),

            /// SECURITY
            const ProfileSectionTitle(title: "Security"),

            ProfileSettingsTile(
              title: "Change Password",
              icon: Icons.lock_outline,
              onTap: () {
                Get.toNamed("/change_pass");
              },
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
