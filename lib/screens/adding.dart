import 'package:flutter/material.dart';
import 'package:medicinerem/model/medicine_model.dart';
import 'package:medicinerem/services/service.dart';
import 'package:medicinerem/widgets/custom_text_field.dart';


class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final formKey = GlobalKey<FormState>();
  final patientCtrl = TextEditingController();
  final medicineCtrl = TextEditingController();
  final dosageCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final timeCtrl = TextEditingController();

  final MedicineService _medicineService = MedicineService();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        dateCtrl.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final hour = picked.hour.toString().padLeft(2, '0');
      final minute = picked.minute.toString().padLeft(2, '0');
      setState(() => timeCtrl.text = "$hour:$minute");
    }
  }

  TimeOfDay _parseTime(String timeStr) {
    final parts = timeStr.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  }

  void saveMedicine() async {
    if (!formKey.currentState!.validate()) return;

    DateTime selectedDate = dateCtrl.text.trim().isEmpty
        ? DateTime.now()
        : DateTime.parse(dateCtrl.text.trim());

    TimeOfDay selectedTime = timeCtrl.text.trim().isEmpty
        ? TimeOfDay.now()
        : _parseTime(timeCtrl.text.trim());

    final dateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    final medicine = Medicine(
      patient: patientCtrl.text.trim(),
      name: medicineCtrl.text.trim(),
      dosage: dosageCtrl.text.trim(),
      time: dateTime,
      taken: false, date: '',
 
    );

    await _medicineService.addMedicine(medicine);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Medicine Added")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Medicine"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              CustomTextField(
                label: "Patient Name",
                controller: patientCtrl,
                icon: Icons.person,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Medicine Name",
                controller: medicineCtrl,
                icon: Icons.medical_services,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: "Dosage",
                controller: dosageCtrl,
                icon: Icons.format_list_numbered,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: dateCtrl,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: "Select Date (optional)",
                  prefixIcon: const Icon(Icons.calendar_today, color: Colors.green),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onTap: _pickDate,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: timeCtrl,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: "Select Time",
                  prefixIcon: const Icon(Icons.access_time, color: Colors.green),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onTap: _pickTime,
                validator: (v) => v!.isEmpty ? "Pick a time" : null,
              ),
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.check),
                label: const Text("Save"),
                onPressed: saveMedicine,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
