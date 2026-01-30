import 'package:hive/hive.dart';

part 'medicine_model.g.dart';

@HiveType(typeId: 0)
class Medicine extends HiveObject {
  @HiveField(0)
  String patient;

  @HiveField(1)
  String name;

  @HiveField(2)
  String dosage;

  @HiveField(3)
  DateTime time;

  @HiveField(4)
  String date;

  @HiveField(5)
  bool taken;


  Medicine({
    required this.patient,
    required this.name,
    required this.dosage,
    required this.time,
    required this.date,
    required this.taken,
 
  });
}
