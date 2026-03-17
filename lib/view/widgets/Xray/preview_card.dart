// import 'dart:io';
// import 'package:flutter/material.dart';

// class PreviewCard extends StatelessWidget {
//   final File image;
//   final VoidCallback onAnalyze;
//   final VoidCallback onDelete;
//   final Widget? child;

//   const PreviewCard({
//     super.key,
//     required this.image,
//     required this.onAnalyze,
//     required this.onDelete,
//     this.child,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Uploaded X-ray",
//             style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.file(
//               image,
//               height: 220,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(onPressed: onAnalyze, child: child),
//               ),
//               const SizedBox(width: 10),
//               IconButton(
//                 onPressed: onDelete,
//                 icon: const Icon(Icons.delete, color: Colors.red),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';

class PreviewCard extends StatelessWidget {
  final File image;
  final VoidCallback onAnalyze;
  final VoidCallback onDelete;
  final Widget? child;

  const PreviewCard({
    super.key,
    required this.image,
    required this.onAnalyze,
    required this.onDelete,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final fileName = image.path.split('/').last;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFE3F2FD),
                child: Icon(Icons.image, size: 18, color: Color(0xff2563EB)),
              ),

              const SizedBox(width: 10),

              const Text(
                "Uploaded X-ray",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),

              const Spacer(),

              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Image
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.file(
              image,
              height: 210,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          /// File name
          Text(
            fileName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),

          const SizedBox(height: 16),

          /// Analyze Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff2563EB),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),

              onPressed: onAnalyze,

              child: const Text(
                "Analyze X-ray",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
