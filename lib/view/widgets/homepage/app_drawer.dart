import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppDrawer extends StatelessWidget {
  AppDrawer({super.key});

  final user = Supabase.instance.client.auth.currentUser;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            /// 🔹 Header
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF357ABD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: FutureBuilder(
                future: Supabase.instance.client
                    .from('patients')
                    .select('full_name')
                    .eq("user_id", user!.id)
                    .single(),
                builder: (context, snapshot) {
                  String fullName = "User";

                  if (snapshot.hasData) {
                    final data = snapshot.data as Map;
                    fullName = data['full_name'] ?? "User";
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, size: 30, color: Colors.blue),
                      ),
                      const SizedBox(height: 10),

                      Text(
                        fullName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        user?.email ?? "",
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            /// 🔹 Support Section
            _sectionTitle("Support"),

            _drawerItem(
              icon: Icons.help_outline,
              title: "Help Center",
              onTap: () => Get.toNamed('/helppage'),
            ),

            _drawerItem(
              icon: Icons.question_answer_outlined,
              title: "FAQ",
              onTap: () => Get.toNamed('/faqpage'),
            ),

            _drawerItem(
              icon: Icons.mail_outline,
              title: "Contact Us",
              onTap: () => Get.toNamed('/contactpage'),
            ),

            const Divider(),

            /// 🔹 Legal Section
            _sectionTitle("Legal"),

            _drawerItem(
              icon: Icons.privacy_tip_outlined,
              title: "Privacy Policy",
              onTap: () => Get.toNamed('/privacy&policy'),
            ),

            _drawerItem(
              icon: Icons.description_outlined,
              title: "Terms & Conditions",
              onTap: () => Get.toNamed('/terms_page'),
            ),

            const Spacer(),

            const Divider(),

            /// 🔹 Logout
            _drawerItem(
              icon: Icons.logout,
              title: "Logout",
              color: Colors.red,
              onTap: () {
                // TODO: add logout logic
                Get.offAllNamed('/login');
              },
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  /// 🔹 Section Title
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  /// 🔹 Drawer Item
  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = Colors.black87,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      onTap: onTap,
    );
  }
}
