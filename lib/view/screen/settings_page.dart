import 'package:caremate/view/widgets/profile/logout.dart';
import 'package:caremate/view/widgets/settings/settings_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/settings_controller.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// ================= Account =================
            const SettingsSection(title: "Account"),

            SettingsTile(
              icon: Icons.person,
              title: "Edit Profile",
              onTap: () {
                // Get.toNamed("/editProfile");
              },
            ),

            SettingsTile(
              icon: Icons.lock,
              title: "Change Password",
              onTap: () {},
            ),

            /// ================= Notifications =================
            const SettingsSection(title: "Notifications"),

            Obx(
              () => SettingsTile(
                icon: Icons.notifications,
                title: "Enable Notifications",
                onTap: () {},
              ),
            ),

            /// ================= Appearance =================
            const SettingsSection(title: "Appearance"),

            Obx(
              () => SettingsTile(
                icon: Icons.dark_mode,
                title: "Dark Mode",
                onTap: () {},
              ),
            ),

            /// ================= About =================
            const SettingsSection(title: "About"),

            SettingsTile(icon: Icons.info, title: "About App", onTap: () {}),

            SettingsTile(
              icon: Icons.privacy_tip,
              title: "Privacy Policy",
              onTap: () {},
            ),

            const SizedBox(height: 20),

            /// ================= Logout =================
            SettingsTile(
              icon: Icons.logout,
              title: "Logout",
              onTap: controller.logout,
            ),
          ],
        ),
      ),
    );
  }
}
