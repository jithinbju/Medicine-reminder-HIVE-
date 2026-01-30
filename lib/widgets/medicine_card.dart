import 'package:flutter/material.dart';
import 'package:medicinerem/model/medicine_model.dart';



class MedicineCard extends StatelessWidget {
  final Medicine medicine;
  final VoidCallback onMarkTaken;
  final VoidCallback onEdit;

   MedicineCard({
    super.key,
    required this.medicine,
    required this.onMarkTaken,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding:  EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.green.shade100, shape: BoxShape.circle),
              padding:  EdgeInsets.all(10),
              child:  Icon(Icons.medication, color: Colors.green, size: 22),
            ),
             SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(medicine.patient,
                      style:  TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                  Text(medicine.name,
                      style:  TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                   SizedBox(height: 4),
                  Text("Dosage: ${medicine.dosage}", style:  TextStyle(color: Colors.black54, fontSize: 14)),
                  Text("⏰ ${medicine.time} | 📅 ${medicine.date}",
                      style:  TextStyle(color: Colors.black54, fontSize: 13)),
                ],
              ),
            ),

            Column(
              children: [
                IconButton(icon:  Icon(Icons.edit, color: Colors.blue), onPressed: onEdit),
                medicine.taken
                    ?  Icon(Icons.check_circle, color: Colors.green, size: 28)
                    : ElevatedButton(
                        onPressed: onMarkTaken,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding:  EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child:  Text("Taken", style: TextStyle(color: Colors.white)),
                      ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
