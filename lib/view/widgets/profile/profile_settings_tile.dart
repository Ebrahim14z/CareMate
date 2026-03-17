// import 'package:flutter/material.dart';

// class ProfileSettingsTile extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final VoidCallback onTap;

//   const ProfileSettingsTile({
//     super.key,
//     required this.title,
//     required this.icon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.blue),
//         title: Text(title),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: onTap,
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class ProfileSettingsTile extends StatelessWidget {
  final String title;
  final IconData icon;

  /// لو true يبقى Switch
  final bool isSwitch;

  /// قيمة السويتش
  final bool? value;

  /// تغيير السويتش
  final Function(bool)? onChanged;

  /// للـ navigation
  final VoidCallback? onTap;

  const ProfileSettingsTile({
    super.key,
    required this.title,
    required this.icon,
    this.isSwitch = false,
    this.value,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),

        /// لو Switch
        trailing: isSwitch
            ? Switch(value: value ?? false, onChanged: onChanged)
            /// لو Navigation
            : const Icon(Icons.arrow_forward_ios, size: 16),

        onTap: isSwitch ? null : onTap,
      ),
    );
  }
}
