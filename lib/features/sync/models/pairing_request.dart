import 'package:card_keep/core/constants/db_columns.dart';

import 'sync_enums.dart';

class PairingRequest {
  const PairingRequest({
    required this.requestId,
    required this.deviceId,
    required this.deviceName,
    required this.platform,
    required this.publicKey,
    required this.requestedAt,
  });
  factory PairingRequest.fromJson(Map<String, dynamic> map) {
    return PairingRequest(
      requestId: map[DbColumns.requestId] as String,
      deviceId: map[DbColumns.deviceId] as String,
      deviceName: map[DbColumns.deviceName] as String,
      platform: DevicePlatform.fromDb(map[DbColumns.platform] as String),
      publicKey: map[DbColumns.publicKey] as String,
      requestedAt:
          DateTime.tryParse(map['requestedAt'] as String? ?? '') ??
          DateTime.now().toUtc(),
    );
  }

  final String requestId;
  final String deviceId;
  final String deviceName;
  final DevicePlatform platform;
  final String publicKey;
  final DateTime requestedAt;

  Map<String, dynamic> toJson() {
    return {
      DbColumns.requestId: requestId,
      DbColumns.deviceId: deviceId,
      DbColumns.deviceName: deviceName,
      DbColumns.platform: platform.toDb(),
      DbColumns.publicKey: publicKey,
      DbColumns.requestedAt: requestedAt.toUtc().toIso8601String(),
    };
  }
}
