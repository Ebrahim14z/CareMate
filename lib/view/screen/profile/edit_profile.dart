// import 'package:caremate/controller/profile_Controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class EditProfilePage extends StatelessWidget {
//   EditProfilePage({super.key});

//   final ProfileController controller = Get.find();

//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passController = TextEditingController();

//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     nameController.text = controller.name.value;
//     emailController.text = controller.email.value;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Form(
//           key: formKey,
//           child: ListView(
//             children: [
//               Center(
//                 child: Obx(() {
//                   return CircleAvatar(
//                     radius: 50,
//                     backgroundColor: Colors.blue.shade100,
//                     child: CircleAvatar(
//                       radius: 45,
//                       backgroundImage: controller.imageUrl.value.isNotEmpty
//                           ? NetworkImage(controller.imageUrl.value)
//                           : null,
//                       backgroundColor: Colors.blue,
//                       child: controller.imageUrl.value.isEmpty
//                           ? Text(
//                               controller.name.value[0].toUpperCase(),
//                               style: const TextStyle(
//                                 fontSize: 30,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             )
//                           : null,
//                     ),
//                   );
//                 }),
//               ),

//               const SizedBox(height: 10),

//               TextButton(
//                 onPressed: () {
//                   Get.snackbar("Coming Soon", "Image upload not added yet");
//                 },
//                 child: const Text("Change Photo"),
//               ),

//               const SizedBox(height: 20),

//               TextFormField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   labelText: "Name",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//                 validator: (v) {
//                   if (v == null || v.isEmpty) return "Enter name";
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 15),

//               TextFormField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//                 validator: (v) {
//                   if (v == null || v.isEmpty) return "Enter email";
//                   if (!GetUtils.isEmail(v)) return "Invalid email";
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 15),

//               TextFormField(
//                 controller: passController,
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   labelText: "New Password (optional)",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               ElevatedButton(
//                 onPressed: () {
//                   if (formKey.currentState!.validate()) {
//                     controller.updateProfile(
//                       nameController.text,
//                       emailController.text,
//                     );

//                     if (passController.text.isNotEmpty) {
//                       Get.snackbar("Success", "Password Updated (mock)");
//                     }

//                     Get.back();
//                   }
//                 },
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                 ),
//                 child: const Text(
//                   "Save Changes",
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
