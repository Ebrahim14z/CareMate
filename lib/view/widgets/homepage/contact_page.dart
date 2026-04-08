import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();
  bool isLoading = false;
  String selectedSubject = "General Inquiry";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "We're here to help",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Send us a message and our support team will get back to you.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// Quick Contact Info
            // Card(
            //   shape: RoundedRectangleBorder(
            //     borderRadius: BorderRadius.circular(12),
            //   ),
            //   child: const ListTile(
            //     leading: Icon(Icons.email_outlined),
            //     title: Text("support@yourapp.com"),
            //     subtitle: Text("Email Support"),
            //   ),
            // ),
            const SizedBox(height: 20),

            /// Contact Form
            Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(
                    controller: nameController,
                    label: "Full Name",
                  ),

                  const SizedBox(height: 15),

                  _buildTextField(
                    controller: emailController,
                    label: "Email Address",
                  ),

                  const SizedBox(height: 15),

                  /// Subject Dropdown
                  DropdownButtonFormField<String>(
                    value: selectedSubject,
                    decoration: _inputDecoration("Subject"),
                    items: const [
                      DropdownMenuItem(
                        value: "General Inquiry",
                        child: Text("General Inquiry"),
                      ),
                      DropdownMenuItem(
                        value: "Technical Issue",
                        child: Text("Technical Issue"),
                      ),
                      DropdownMenuItem(
                        value: "Medical Question",
                        child: Text("Medical Question"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedSubject = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  _buildTextField(
                    controller: messageController,
                    label: "Your Message",
                    maxLines: 5,
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                setState(() {
                                  isLoading = true;
                                });

                                final supabase = Supabase.instance.client;

                                try {
                                  await supabase
                                      .from('support_messages')
                                      .insert({
                                        'name': nameController.text.trim(),
                                        'email': emailController.text.trim(),
                                        'subject': selectedSubject,
                                        'message': messageController.text
                                            .trim(),
                                      });

                                  Get.snackbar(
                                    "Success",
                                    "Your message has been sent successfully.",
                                    backgroundColor: Colors.green,
                                    colorText: Colors.white,
                                  );

                                  nameController.clear();
                                  emailController.clear();
                                  messageController.clear();
                                } catch (e) {
                                  Get.snackbar(
                                    "Error",
                                    "Something went wrong. Please try again.",
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                }

                                setState(() {
                                  isLoading = false;
                                });
                              }
                            },
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              "Send Message",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "This field is required";
        }
        return null;
      },
      decoration: _inputDecoration(label),
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
