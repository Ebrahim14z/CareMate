import 'package:caremate/controller/appointment_controller..dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppointmentsPage extends StatelessWidget {
  const MyAppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyAppointmentsController());

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xff1E293B),
            size: 20,
          ),
        ),
        title: const Text(
          "My Appointments",
          style: TextStyle(
            color: Color(0xff1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: GetBuilder<MyAppointmentsController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xff2563EB)),
            );
          }

          if (controller.appointments.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: const Color(0xffEEF4FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.calendar_today_outlined,
                      color: Color(0xff2563EB),
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "No Appointments Yet",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "You have no upcoming appointments.",
                    style: TextStyle(fontSize: 13, color: Color(0xff94A3B8)),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: controller.appointments.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final appointment = controller.appointments[index];
              final status = appointment["status"] ?? "pending";
              final doctorName = appointment["doctor_name"] ?? "Unknown Doctor";
              final rawTime = appointment["appointment_time"]?.toString() ?? "";

              String formattedDate = "";
              String formattedTime = "";
              try {
                final dt = DateTime.parse(rawTime);
                formattedDate =
                    "${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}";
                final hour = dt.hour;
                final minute = dt.minute.toString().padLeft(2, '0');
                final period = hour >= 12 ? "PM" : "AM";
                final displayHour = hour > 12
                    ? hour - 12
                    : (hour == 0 ? 12 : hour);
                formattedTime = "$displayHour:$minute $period";
              } catch (_) {
                formattedDate = rawTime;
              }

              return Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.07),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Top color bar حسب الـ status
                        Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: _getStatusColor(status),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              // Doctor icon
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: const Color(0xffEEF4FF),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.person,
                                  color: Color(0xff2563EB),
                                  size: 28,
                                ),
                              ),

                              const SizedBox(width: 14),

                              // Info
                              // Expanded(
                              //   child: Column(
                              //     crossAxisAlignment: CrossAxisAlignment.start,
                              //     children: [
                              //       Text(
                              //         doctorName,
                              //         style: const TextStyle(
                              //           fontSize: 15,
                              //           fontWeight: FontWeight.bold,
                              //           color: Color(0xff1E293B),
                              //         ),
                              //       ),
                              //       const SizedBox(height: 6),
                              //       Row(
                              //         children: [
                              //           const Icon(
                              //             Icons.calendar_today_outlined,
                              //             size: 13,
                              //             color: Color(0xff94A3B8),
                              //           ),
                              //           const SizedBox(width: 4),
                              //           Text(
                              //             formattedDate,
                              //             style: const TextStyle(
                              //               fontSize: 12,
                              //               color: Color(0xff64748B),
                              //             ),
                              //           ),
                              //           const SizedBox(width: 12),
                              //           const Icon(
                              //             Icons.access_time_rounded,
                              //             size: 13,
                              //             color: Color(0xff94A3B8),
                              //           ),
                              //           const SizedBox(width: 4),
                              //           Text(
                              //             formattedTime,
                              //             style: const TextStyle(
                              //               fontSize: 12,
                              //               color: Color(0xff64748B),
                              //             ),
                              //           ),
                              //         ],
                              //       ),
                              //     ],
                              //   ),
                              // ),
                              // Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      doctorName,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff1E293B),
                                      ),
                                      overflow:
                                          TextOverflow.ellipsis, // ← أضيف دي
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 6),
                                    // ← غيّر الـ Row دي لـ Column
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.calendar_today_outlined,
                                              size: 13,
                                              color: Color(0xff94A3B8),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              formattedDate,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xff64748B),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.access_time_rounded,
                                              size: 13,
                                              color: Color(0xff94A3B8),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              formattedTime,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: Color(0xff64748B),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // Status badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(
                                    status,
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: _getStatusColor(status),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      _capitalizeStatus(status),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: _getStatusColor(status),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🔴 Delete button (UI only)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        controller.removeFromUI(index);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "confirmed":
        return const Color(0xff22C55E);
      case "cancelled":
        return const Color(0xffEF4444);
      case "completed":
        return const Color(0xff2563EB);
      default:
        return const Color(0xffF59E0B);
    }
  }

  String _capitalizeStatus(String status) {
    if (status.isEmpty) return "";
    return status[0].toUpperCase() + status.substring(1);
  }
}
