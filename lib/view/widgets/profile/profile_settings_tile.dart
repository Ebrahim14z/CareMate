import 'package:flutter/material.dart';

class ProfileSettingsTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSwitch;
  final bool isDanger;
  final bool? value;
  final Function(bool)? onChanged;
  final VoidCallback? onTap;

  const ProfileSettingsTile({
    super.key,
    required this.title,
    required this.icon,
    this.isSwitch = false,
    this.isDanger = false,
    this.value,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color accentColor = isDanger
        ? const Color(0xFFE57373)
        : const Color(0xFF6C63FF);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEEEF8), width: 1),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(isDanger ? 0.06 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: isDanger
                  ? const LinearGradient(
                      colors: [Color(0xFFE57373), Color(0xFFEF9A9A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF9B59B6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
              borderRadius: BorderRadius.circular(13),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),

          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDanger
                    ? const Color(0xFFE57373)
                    : const Color(0xFF1A1A2E),
                letterSpacing: 0.1,
              ),
            ),
          ),

          // Trailing
          if (isSwitch)
            Switch(
              value: value ?? false,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: const Color(0xFF6C63FF),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: const Color(0xFFE0E0EE),
            )
          else
            GestureDetector(
              onTap: onTap,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5FA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: const Color(0xFF1A1A2E).withOpacity(0.25),
                  size: 18,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
