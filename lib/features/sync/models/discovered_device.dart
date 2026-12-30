import 'package:card_keep/core/constants/db_columns.dart';

import 'sync_enums.dart';

class DiscoveredDevice {
  const DiscoveredDevice({
    required this.deviceId,
    required this.deviceName,
    required this.platform,
    required this.ipAddress,
    required this.port,
    required this.publicKey,
    required this.lastSeen,
  });
  factory DiscoveredDevice.fromJson(Map<String, dynamic> map) {
    return DiscoveredDevice(
      deviceId: map[DbColumns.deviceId] as String,
      deviceName: map[DbColumns.deviceName] as String,
      platform: DevicePlatform.fromDb(map[DbColumns.platform] as String),
      ipAddress: map[DbColumns.ipAddress] as String,
      port: map[DbColumns.port] as int,
      publicKey: map[DbColumns.publicKey] as String,
      lastSeen:
          DateTime.tryParse(map[DbColumns.lastSeen] as String? ?? '') ??
          DateTime.now(),
    );
  }

  final String deviceId;
  final String deviceName;
  final DevicePlatform platform;
  final String ipAddress;
  final int port;
  final String publicKey;
  final DateTime lastSeen;

  Map<String, dynamic> toJson() {
    return {
      DbColumns.deviceId: deviceId,
      DbColumns.deviceName: deviceName,
      DbColumns.platform: platform.toDb(),
      DbColumns.ipAddress: ipAddress,
      DbColumns.port: port,
      DbColumns.publicKey: publicKey,
      DbColumns.lastSeen: lastSeen.toUtc().toIso8601String(),
    };
  }
}
