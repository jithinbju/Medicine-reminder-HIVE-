import 'package:flutter/material.dart';
import 'package:medicinerem/services/service.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:medicinerem/model/medicine_model.dart';


class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final MedicineService _medicineService = MedicineService();
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
  }

  // Get medicines for selected day
  List<Medicine> _getMedicinesForDay(DateTime day, List<Medicine> allMeds) {
    return allMeds.where((med) {
      final medDate = med.time; // assuming `time` is DateTime in your model
      return medDate.year == day.year &&
          medDate.month == day.month &&
          medDate.day == day.day;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "Calendar",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.green[300],
                  shape: BoxShape.circle,
                ),
                selectedDecoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                weekendTextStyle: const TextStyle(color: Colors.red),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Use ValueListenableBuilder to automatically update when Hive changes
            Expanded(
              child: ValueListenableBuilder<List<Medicine>>(
                valueListenable: _medicineService.medicinesNotifier,
                builder: (context, allMeds, _) {
                  final medicinesForSelectedDay =
                      _getMedicinesForDay(_selectedDay!, allMeds);

                  if (medicinesForSelectedDay.isEmpty) {
                    return const Center(
                        child: Text("No medicines for this day"));
                  }

                  return ListView.builder(
                    itemCount: medicinesForSelectedDay.length,
                    itemBuilder: (context, index) {
                      final medicine = medicinesForSelectedDay[index];
                      return Card(
                        child: ListTile(
                          title: Text(medicine.name),
                          subtitle: Text(
                              "${medicine.time.hour.toString().padLeft(2,'0')}:${medicine.time.minute.toString().padLeft(2,'0')}"),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
