// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:caremate/controller/edit_profile_controller.dart';

// class EditProfilePage extends StatelessWidget {
//   EditProfilePage({super.key});

//   final EditProfileController controller = Get.put(EditProfileController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         return Form(
//           key: controller.formKey,
//           child: ListView(
//             padding: const EdgeInsets.all(20),
//             children: [
//               /// Full Name
//               TextFormField(
//                 controller: controller.nameController,
//                 decoration: const InputDecoration(
//                   labelText: "Full Name",
//                   prefixIcon: Icon(Icons.person),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.trim().length < 3) {
//                     return "Enter valid name";
//                   }
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 15),

//               /// Phone
//               TextFormField(
//                 controller: controller.phoneController,
//                 keyboardType: TextInputType.phone,
//                 decoration: const InputDecoration(
//                   labelText: "Phone Number",
//                   prefixIcon: Icon(Icons.phone),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.trim().length < 10) {
//                     return "Enter valid phone number";
//                   }
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 15),

//               /// Date of Birth
//               TextFormField(
//                 controller: controller.dobController,
//                 readOnly: true,
//                 onTap: () => controller.pickDate(context),
//                 decoration: const InputDecoration(
//                   labelText: "Date of Birth",
//                   prefixIcon: Icon(Icons.calendar_today),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Select date of birth";
//                   }
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 15),

//               /// Gender Dropdown
//               Obx(
//                 () => DropdownButtonFormField<String>(
//                   value: controller.gender.value.isEmpty
//                       ? null
//                       : controller.gender.value,
//                   decoration: const InputDecoration(
//                     labelText: "Gender",
//                     prefixIcon: Icon(Icons.person_outline),
//                   ),
//                   items: ["Male", "Female"]
//                       .map((g) => DropdownMenuItem(value: g, child: Text(g)))
//                       .toList(),
//                   onChanged: (value) {
//                     controller.gender.value = value ?? "";
//                   },
//                   validator: (value) => value == null ? "Select gender" : null,
//                 ),
//               ),

//               const SizedBox(height: 30),

//               /// Save Button
//               SizedBox(
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: controller.saveProfile,
//                   child: const Text("Save Changes"),
//                 ),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:caremate/controller/edit_profile_controller.dart';

class EditProfilePage extends StatelessWidget {
  EditProfilePage({super.key});

  final EditProfileController controller = Get.put(EditProfileController());

  InputDecoration _fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: const Color(0xFF1A1A2E).withOpacity(0.45),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
      ),
      floatingLabelStyle: const TextStyle(
        color: Color(0xFF6C63FF),
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.6,
      ),
      prefixIcon: Container(
        margin: const EdgeInsets.all(10),
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C63FF).withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
      filled: true,
      fillColor: const Color(0xFFF5F5FA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFEEEEF8), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFEEEEF8), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFE57373), width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFE57373), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F0F8),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0EE), width: 1),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: const Color(0xFF1A1A2E).withOpacity(0.6),
              size: 16,
            ),
          ),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
          );
        }

        return Form(
          key: controller.formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
            children: [
              // Section label
              _sectionLabel('Personal Details'),
              const SizedBox(height: 14),

              // Full Name
              TextFormField(
                controller: controller.nameController,
                style: const TextStyle(
                  color: Color(0xFF1A1A2E),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                decoration: _fieldDecoration(
                  'Full Name',
                  Icons.person_outline_rounded,
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 3) {
                    return 'Enter a valid name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 14),

              // Phone
              TextFormField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                style: const TextStyle(
                  color: Color(0xFF1A1A2E),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                decoration: _fieldDecoration(
                  'Phone Number',
                  Icons.phone_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().length < 10) {
                    return 'Enter a valid phone number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 24),
              _sectionLabel('Additional Info'),
              const SizedBox(height: 14),

              // Date of Birth
              TextFormField(
                controller: controller.dobController,
                readOnly: true,
                onTap: () => controller.pickDate(context),
                style: const TextStyle(
                  color: Color(0xFF1A1A2E),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                decoration: _fieldDecoration(
                  'Date of Birth',
                  Icons.calendar_month_outlined,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Select date of birth';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 14),

              // Gender Dropdown
              Obx(
                () => DropdownButtonFormField<String>(
                  value: controller.gender.value.isEmpty
                      ? null
                      : controller.gender.value,
                  dropdownColor: Colors.white,
                  style: const TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF1A1A2E).withOpacity(0.3),
                  ),
                  decoration: _fieldDecoration(
                    'Gender',
                    Icons.people_outline_rounded,
                  ),
                  items: ['Male', 'Female']
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (value) => controller.gender.value = value ?? '',
                  validator: (value) => value == null ? 'Select gender' : null,
                ),
              ),

              const SizedBox(height: 36),

              // Save Button
              GestureDetector(
                onTap: controller.saveProfile,
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6C63FF).withOpacity(0.4),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Save Changes',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF1A1A2E).withOpacity(0.35),
        letterSpacing: 1.2,
      ),
    );
  }
}
