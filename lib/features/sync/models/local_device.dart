import '../../../../core/constants/db_columns.dart';

/// يمثل الجهاز الحالي الذي يعمل عليه التطبيق، وليس جميع الأجهزة المرتبطة بالحساب.
class LocalDevice {
  const LocalDevice({required this.deviceId});

  factory LocalDevice.fromMap(Map<String, dynamic> map) {
    return LocalDevice(deviceId: map[DbColumns.deviceId] as String);
  }

  final String deviceId;

  Map<String, dynamic> toMap() {
    return {DbColumns.id: 1, DbColumns.deviceId: deviceId};
  }
}
