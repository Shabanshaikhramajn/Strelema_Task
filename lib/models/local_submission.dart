import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class LocalSubmission extends HiveObject {
  @HiveField(0)
  String dateTime;

  @HiveField(1)
  double latitude;

  @HiveField(2)
  double longitude;

  LocalSubmission({
    required this.dateTime,
    required this.latitude,
    required this.longitude,
  });
}