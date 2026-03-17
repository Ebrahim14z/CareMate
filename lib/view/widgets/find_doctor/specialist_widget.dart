// import 'package:flutter/material.dart';

// class SpecialtiesList extends StatelessWidget {
//   final List<String> list;
//   final Function(String) onTap;
//   final String selected;

//   const SpecialtiesList({
//     super.key,
//     required this.list,
//     required this.onTap,
//     required this.selected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 48,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: list.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 10),
//         itemBuilder: (context, i) {
//           return GestureDetector(
//             onTap: () => onTap(list[i]),
//             child: Chip(
//               label: Text(list[i]),
//               backgroundColor: selected == list[i] ? Colors.blue : Colors.white,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class SpecialtiesList extends StatelessWidget {
  final List<String> list;
  final Function(String) onTap;
  final String selected;

  const SpecialtiesList({
    super.key,
    required this.list,
    required this.onTap,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final isSelected = selected == list[i];

          return GestureDetector(
            onTap: () => onTap(list[i]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF2563EB) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF2563EB)
                      : Colors.grey.shade300,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: Colors.blue.withOpacity(.2),
                          blurRadius: 10,
                        ),
                      ]
                    : [],
              ),
              child: Text(
                list[i],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
