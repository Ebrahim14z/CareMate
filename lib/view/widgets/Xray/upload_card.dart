import 'package:flutter/material.dart';

class UploadCard extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;

  const UploadCard({
    super.key,
    required this.onCamera,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [
          /// Upload Icon
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.blue.shade100, Colors.blue.shade50],
              ),
            ),
            child: const Icon(
              Icons.cloud_upload_rounded,
              size: 42,
              color: Color(0xff2563EB),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Upload X-ray Image",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 6),

          Text(
            "JPG, PNG",
            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
          ),

          const SizedBox(height: 22),

          Row(
            children: [
              /// Camera Button
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2563EB),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  onPressed: onCamera,

                  icon: const Icon(Icons.camera_alt, color: Colors.white),

                  label: const Text(
                    "Camera",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              /// Gallery Button
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xff2563EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),

                  onPressed: onGallery,

                  icon: const Icon(Icons.image, color: Color(0xff2563EB)),

                  label: const Text(
                    "Gallery",
                    style: TextStyle(color: Color(0xff2563EB)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
