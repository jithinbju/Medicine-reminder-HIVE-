// import 'package:flutter/material.dart';
// import 'package:medicinereminder/services/service.dart';
// import 'package:medicinereminder/model/medicine_model.dart';

// class Notifications extends StatefulWidget {
//   const Notifications({super.key});

//   @override
//   State<Notifications> createState() => _NotificationsState();
// }

// class _NotificationsState extends State<Notifications> {
//   final MedicineService _medicineService = MedicineService();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Notifications"),
//         backgroundColor: Colors.green,
//       ),
//       body: ValueListenableBuilder<List<Medicine>>(
//         valueListenable: _medicineService.medicinesNotifier,
//         builder: (context, medicines, _) {
//           if (medicines.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No scheduled medicines yet",
//                 style: TextStyle(fontSize: 16, color: Colors.black54),
//               ),
//             );
//           }

//           // Sort by time
//           medicines.sort((a, b) => a.time.compareTo(b.time));

//           return ListView.builder(
//             padding: const EdgeInsets.all(12),
//             itemCount: medicines.length,
//             itemBuilder: (context, index) {
//               final med = medicines[index];
//               final timeString =
//                   "${med.time.hour.toString().padLeft(2, '0')}:${med.time.minute.toString().padLeft(2, '0')}";
//               final dateString =
//                   "${med.time.year}-${med.time.month.toString().padLeft(2, '0')}-${med.time.day.toString().padLeft(2, '0')}";

//               return Card(
//                 margin: const EdgeInsets.symmetric(vertical: 6),
//                 child: ListTile(
//                   leading: const Icon(Icons.notifications, color: Colors.green),
//                   title: Text(med.name),
//                   subtitle: Text("Reminder on $dateString at $timeString"),
//                   trailing: med.taken
//                       ? const Icon(Icons.check_circle, color: Colors.green)
//                       : const Icon(Icons.access_time, color: Colors.orange),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
