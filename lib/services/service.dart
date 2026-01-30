import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:medicinerem/model/medicine_model.dart';

class MedicineService {
  final Box<Medicine> _box = Hive.box('medicinesBox');

 
  final ValueNotifier<List<Medicine>> medicinesNotifier = ValueNotifier([]);

  MedicineService() {
    medicinesNotifier.value = _box.values.toList();
  }

  Future<void> addMedicine(Medicine medicine) async {
    await _box.add(medicine);
    _refreshMedicines();
  }

  Future<void> editMedicine(int index, Medicine updatedMedicine) async {
    await _box.putAt(index, updatedMedicine);
    _refreshMedicines();
  }

  Future<void> markAsTaken(int index) async {
    final med = _box.getAt(index);
    if (med != null) {
      med.taken = true;
      await med.save();
      _refreshMedicines();
    }
  }

  Future<void> deleteMedicine(int index) async {
    await _box.deleteAt(index);
    _refreshMedicines();
  }

  void _refreshMedicines() {
    medicinesNotifier.value = _box.values.toList();
  }

 
  int get totalMeds => _box.length;

  int get completedMeds =>
      _box.values.where((med) => med.taken == true).length;

  int get remainingMeds => totalMeds - completedMeds;
}
