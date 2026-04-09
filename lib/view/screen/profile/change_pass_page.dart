// import 'package:caremate/controller/change_pass_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ChangePasswordPage extends StatelessWidget {
//   ChangePasswordPage({super.key});

//   final ChangePasswordController controller = Get.put(
//     ChangePasswordController(),
//   );

//   final currentPassword = TextEditingController();
//   final newPassword = TextEditingController();
//   final confirmPassword = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Change Password")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: currentPassword,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: "Current Password"),
//             ),
//             const SizedBox(height: 15),
//             TextField(
//               controller: newPassword,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: "New Password"),
//             ),
//             const SizedBox(height: 15),
//             TextField(
//               controller: confirmPassword,
//               obscureText: true,
//               decoration: const InputDecoration(
//                 labelText: "Confirm New Password",
//               ),
//             ),
//             const SizedBox(height: 30),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: () {
//                   if (newPassword.text != confirmPassword.text) {
//                     Get.snackbar("Error", "Passwords do not match");
//                     return;
//                   }

//                   if (newPassword.text.length < 6) {
//                     Get.snackbar("Error", "Password too short");
//                     return;
//                   }

//                   controller.changePassword(
//                     currentPass: currentPassword.text.trim(),
//                     newPass: newPassword.text.trim(),
//                   );
//                 },
//                 child: const Text("Update Password"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:caremate/controller/change_pass_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ChangePasswordPage extends StatefulWidget {
//   const ChangePasswordPage({super.key});

//   @override
//   State<ChangePasswordPage> createState() => _ChangePasswordPageState();
// }

// class _ChangePasswordPageState extends State<ChangePasswordPage>
//     with TickerProviderStateMixin {
//   final ChangePasswordController controller = Get.put(
//     ChangePasswordController(),
//   );

//   final currentPassword = TextEditingController();
//   final newPassword = TextEditingController();
//   final confirmPassword = TextEditingController();

//   bool _obscureCurrent = true;
//   bool _obscureNew = true;
//   bool _obscureConfirm = true;

//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;

//   // Strength indicator
//   double _passwordStrength = 0;
//   String _strengthLabel = '';
//   Color _strengthColor = Colors.transparent;

//   @override
//   void initState() {
//     super.initState();

//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );
//     _slideController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );

//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeOut,
//     );
//     _slideAnimation =
//         Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
//           CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
//         );

//     _fadeController.forward();
//     _slideController.forward();

//     newPassword.addListener(_evaluateStrength);
//   }

//   void _evaluateStrength() {
//     final pass = newPassword.text;
//     double strength = 0;
//     if (pass.length >= 8) strength += 0.25;
//     if (pass.contains(RegExp(r'[A-Z]'))) strength += 0.25;
//     if (pass.contains(RegExp(r'[0-9]'))) strength += 0.25;
//     if (pass.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) strength += 0.25;

//     String label = '';
//     Color color = Colors.transparent;
//     if (strength <= 0.25) {
//       label = 'Weak';
//       color = const Color(0xFFE57373);
//     } else if (strength <= 0.5) {
//       label = 'Fair';
//       color = const Color(0xFFFFB74D);
//     } else if (strength <= 0.75) {
//       label = 'Good';
//       color = const Color(0xFF81C784);
//     } else {
//       label = 'Strong';
//       color = const Color(0xFF4CAF50);
//     }

//     setState(() {
//       _passwordStrength = strength;
//       _strengthLabel = pass.isEmpty ? '' : label;
//       _strengthColor = pass.isEmpty ? Colors.transparent : color;
//     });
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     currentPassword.dispose();
//     newPassword.dispose();
//     confirmPassword.dispose();
//     super.dispose();
//   }

//   void _submit() {
//     if (newPassword.text != confirmPassword.text) {
//       _showSnack('Passwords do not match', isError: true);
//       return;
//     }
//     if (newPassword.text.length < 6) {
//       _showSnack('Password must be at least 6 characters', isError: true);
//       return;
//     }
//     controller.changePassword(
//       currentPass: currentPassword.text.trim(),
//       newPass: newPassword.text.trim(),
//     );
//   }

//   void _showSnack(String message, {bool isError = false}) {
//     Get.snackbar(
//       isError ? 'Error' : 'Success',
//       message,
//       backgroundColor: isError
//           ? const Color(0xFFE57373)
//           : const Color(0xFF4CAF50),
//       colorText: Colors.white,
//       borderRadius: 16,
//       margin: const EdgeInsets.all(16),
//       snackPosition: SnackPosition.TOP,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0F0F14),
//       body: SafeArea(
//         child: FadeTransition(
//           opacity: _fadeAnimation,
//           child: SlideTransition(
//             position: _slideAnimation,
//             child: CustomScrollView(
//               slivers: [
//                 _buildSliverAppBar(),
//                 SliverToBoxAdapter(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildHeaderSection(),
//                         const SizedBox(height: 40),
//                         _buildFieldsCard(),
//                         const SizedBox(height: 32),
//                         _buildSubmitButton(),
//                         const SizedBox(height: 20),
//                         _buildSecurityNote(),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSliverAppBar() {
//     return SliverAppBar(
//       backgroundColor: const Color(0xFF0F0F14),
//       elevation: 0,
//       floating: true,
//       leading: GestureDetector(
//         onTap: () => Get.back(),
//         child: Container(
//           margin: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: const Color(0xFF1C1C26),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: const Color(0xFF2E2E3E), width: 1),
//           ),
//           child: const Icon(
//             Icons.arrow_back_ios_new_rounded,
//             color: Colors.white70,
//             size: 16,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeaderSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 52,
//           height: 52,
//           decoration: BoxDecoration(
//             gradient: const LinearGradient(
//               colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF6C63FF).withOpacity(0.35),
//                 blurRadius: 20,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: const Icon(
//             Icons.lock_outline_rounded,
//             color: Colors.white,
//             size: 26,
//           ),
//         ),
//         const SizedBox(height: 20),
//         const Text(
//           'Change\nPassword',
//           style: TextStyle(
//             fontFamily: 'serif',
//             fontSize: 36,
//             fontWeight: FontWeight.w700,
//             color: Colors.white,
//             height: 1.15,
//             letterSpacing: -0.5,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Text(
//           'Keep your account secure with a strong password.',
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.white.withOpacity(0.45),
//             height: 1.5,
//             letterSpacing: 0.1,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildFieldsCard() {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF16161F),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(color: const Color(0xFF2A2A38), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.4),
//             blurRadius: 30,
//             offset: const Offset(0, 12),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           _buildPasswordField(
//             label: 'Current Password',
//             hint: 'Enter your current password',
//             controller: currentPassword,
//             obscure: _obscureCurrent,
//             icon: Icons.lock_outline_rounded,
//             onToggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
//             showDivider: true,
//           ),
//           _buildPasswordField(
//             label: 'New Password',
//             hint: 'Create a strong new password',
//             controller: newPassword,
//             obscure: _obscureNew,
//             icon: Icons.vpn_key_outlined,
//             onToggle: () => setState(() => _obscureNew = !_obscureNew),
//             showStrengthBar: true,
//             showDivider: true,
//           ),
//           _buildPasswordField(
//             label: 'Confirm Password',
//             hint: 'Repeat your new password',
//             controller: confirmPassword,
//             obscure: _obscureConfirm,
//             icon: Icons.check_circle_outline_rounded,
//             onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
//             showDivider: false,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPasswordField({
//     required String label,
//     required String hint,
//     required TextEditingController controller,
//     required bool obscure,
//     required IconData icon,
//     required VoidCallback onToggle,
//     bool showDivider = true,
//     bool showStrengthBar = false,
//   }) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Icon(icon, size: 15, color: const Color(0xFF6C63FF)),
//                   const SizedBox(width: 8),
//                   Text(
//                     label,
//                     style: const TextStyle(
//                       color: Color(0xFF6C63FF),
//                       fontSize: 11.5,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.8,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               TextField(
//                 controller: controller,
//                 obscureText: obscure,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 15,
//                   fontWeight: FontWeight.w400,
//                   letterSpacing: 0.2,
//                 ),
//                 decoration: InputDecoration(
//                   hintText: hint,
//                   hintStyle: TextStyle(
//                     color: Colors.white.withOpacity(0.2),
//                     fontSize: 14,
//                   ),
//                   border: InputBorder.none,
//                   isDense: true,
//                   contentPadding: EdgeInsets.zero,
//                   suffixIcon: GestureDetector(
//                     onTap: onToggle,
//                     child: Icon(
//                       obscure
//                           ? Icons.visibility_off_outlined
//                           : Icons.visibility_outlined,
//                       color: Colors.white.withOpacity(0.3),
//                       size: 20,
//                     ),
//                   ),
//                 ),
//               ),
//               if (showStrengthBar && newPassword.text.isNotEmpty) ...[
//                 const SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(4),
//                         child: LinearProgressIndicator(
//                           value: _passwordStrength,
//                           minHeight: 3,
//                           backgroundColor: Colors.white.withOpacity(0.08),
//                           valueColor: AlwaysStoppedAnimation<Color>(
//                             _strengthColor,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Text(
//                       _strengthLabel,
//                       style: TextStyle(
//                         color: _strengthColor,
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ],
//           ),
//         ),
//         if (showDivider) Container(height: 1, color: const Color(0xFF2A2A38)),
//       ],
//     );
//   }

//   Widget _buildSubmitButton() {
//     return GestureDetector(
//       onTap: _submit,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         width: double.infinity,
//         height: 58,
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           ),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFF6C63FF).withOpacity(0.4),
//               blurRadius: 24,
//               offset: const Offset(0, 10),
//             ),
//           ],
//         ),
//         child: const Center(
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.lock_reset_rounded, color: Colors.white, size: 20),
//               SizedBox(width: 10),
//               Text(
//                 'Update Password',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   letterSpacing: 0.3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSecurityNote() {
//     return Center(
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             Icons.shield_outlined,
//             size: 13,
//             color: Colors.white.withOpacity(0.25),
//           ),
//           const SizedBox(width: 6),
//           Text(
//             'Secured with end-to-end encryption',
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.25),
//               fontSize: 12,
//               letterSpacing: 0.2,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:caremate/controller/change_pass_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage>
    with TickerProviderStateMixin {
  final ChangePasswordController controller = Get.put(
    ChangePasswordController(),
  );

  final currentPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  double _passwordStrength = 0;
  String _strengthLabel = '';
  Color _strengthColor = Colors.transparent;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
    _slideController.forward();

    newPassword.addListener(_evaluateStrength);
  }

  void _evaluateStrength() {
    final pass = newPassword.text;
    double strength = 0;
    if (pass.length >= 8) strength += 0.25;
    if (pass.contains(RegExp(r'[A-Z]'))) strength += 0.25;
    if (pass.contains(RegExp(r'[0-9]'))) strength += 0.25;
    if (pass.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) strength += 0.25;

    String label = '';
    Color color = Colors.transparent;
    if (strength <= 0.25) {
      label = 'Weak';
      color = const Color(0xFFE57373);
    } else if (strength <= 0.5) {
      label = 'Fair';
      color = const Color(0xFFFFB74D);
    } else if (strength <= 0.75) {
      label = 'Good';
      color = const Color(0xFF81C784);
    } else {
      label = 'Strong';
      color = const Color(0xFF4CAF50);
    }

    setState(() {
      _passwordStrength = strength;
      _strengthLabel = pass.isEmpty ? '' : label;
      _strengthColor = pass.isEmpty ? Colors.transparent : color;
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    currentPassword.dispose();
    newPassword.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  void _submit() {
    if (newPassword.text != confirmPassword.text) {
      _showSnack('Passwords do not match', isError: true);
      return;
    }
    if (newPassword.text.length < 6) {
      _showSnack('Password must be at least 6 characters', isError: true);
      return;
    }
    controller.changePassword(
      currentPass: currentPassword.text.trim(),
      newPass: newPassword.text.trim(),
    );
  }

  void _showSnack(String message, {bool isError = false}) {
    Get.snackbar(
      isError ? 'Error' : 'Success',
      message,
      backgroundColor: isError
          ? const Color(0xFFE57373)
          : const Color(0xFF4CAF50),
      colorText: Colors.white,
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      snackPosition: SnackPosition.TOP,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: CustomScrollView(
              slivers: [
                _buildSliverAppBar(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeaderSection(),
                        const SizedBox(height: 40),
                        _buildFieldsCard(),
                        const SizedBox(height: 32),
                        _buildSubmitButton(),
                        const SizedBox(height: 20),
                        _buildSecurityNote(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      floating: true,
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
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C63FF).withOpacity(0.35),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.lock_outline_rounded,
            color: Colors.white,
            size: 26,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Change\nPassword',
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A2E),
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Keep your account secure with a strong password.',
          style: TextStyle(
            fontSize: 14,
            color: const Color(0xFF1A1A2E).withOpacity(0.5),
            height: 1.5,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }

  Widget _buildFieldsCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5FA),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE0E0EE), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildPasswordField(
            label: 'Current Password',
            hint: 'Enter your current password',
            controller: currentPassword,
            obscure: _obscureCurrent,
            icon: Icons.lock_outline_rounded,
            onToggle: () => setState(() => _obscureCurrent = !_obscureCurrent),
            showDivider: true,
          ),
          _buildPasswordField(
            label: 'New Password',
            hint: 'Create a strong new password',
            controller: newPassword,
            obscure: _obscureNew,
            icon: Icons.vpn_key_outlined,
            onToggle: () => setState(() => _obscureNew = !_obscureNew),
            showStrengthBar: true,
            showDivider: true,
          ),
          _buildPasswordField(
            label: 'Confirm Password',
            hint: 'Repeat your new password',
            controller: confirmPassword,
            obscure: _obscureConfirm,
            icon: Icons.check_circle_outline_rounded,
            onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
            showDivider: false,
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required bool obscure,
    required IconData icon,
    required VoidCallback onToggle,
    bool showDivider = true,
    bool showStrengthBar = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 15, color: const Color(0xFF6C63FF)),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFF6C63FF),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: controller,
                obscureText: obscure,
                style: const TextStyle(
                  color: Color(0xFF1A1A2E),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.2,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: TextStyle(
                    color: const Color(0xFF1A1A2E).withOpacity(0.25),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  suffixIcon: GestureDetector(
                    onTap: onToggle,
                    child: Icon(
                      obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: const Color(0xFF1A1A2E).withOpacity(0.3),
                      size: 20,
                    ),
                  ),
                ),
              ),
              if (showStrengthBar && newPassword.text.isNotEmpty) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _passwordStrength,
                          minHeight: 3,
                          backgroundColor: const Color(
                            0xFF1A1A2E,
                          ).withOpacity(0.08),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _strengthColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _strengthLabel,
                      style: TextStyle(
                        color: _strengthColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (showDivider) Container(height: 1, color: const Color(0xFFE8E8F0)),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return GestureDetector(
      onTap: _submit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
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
              Icon(Icons.lock_reset_rounded, color: Colors.white, size: 20),
              SizedBox(width: 10),
              Text(
                'Update Password',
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
    );
  }

  Widget _buildSecurityNote() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shield_outlined,
            size: 13,
            color: const Color(0xFF1A1A2E).withOpacity(0.25),
          ),
          const SizedBox(width: 6),
          Text(
            'Secured with end-to-end encryption',
            style: TextStyle(
              color: const Color(0xFF1A1A2E).withOpacity(0.25),
              fontSize: 12,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
