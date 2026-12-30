import '../../../../core/constants/db_columns.dart';
import 'sync_enums.dart';

/// يمثل أي جهاز موثوق تم ربطه بحسابك عن طريق QR.
class SyncDevice {
  final String deviceId;
  final String deviceName;
  final DevicePlatform platform;
  final String publicKey;
  final DateTime createdAt;
  final DateTime? lastSeenAt;
  final DateTime? revokedAt;

  const SyncDevice({
    required this.deviceId,
    required this.deviceName,
    required this.platform,
    required this.publicKey,
    required this.createdAt,
    this.lastSeenAt,
    this.revokedAt,
  });

  bool get isRevoked => revokedAt != null;

  // DateTime? في lastSeenAt وrevokedAt لأن الجهاز قد يكون جديدًا ولم يتصل بعد، أو لم يتم إلغاء الثقة به.

  factory SyncDevice.fromMap(Map<String, dynamic> map) {
    return SyncDevice(
      deviceId: map[DbColumns.deviceId] as String,
      deviceName: map[DbColumns.deviceName] as String,
      platform: DevicePlatform.fromDb(map[DbColumns.platform] as String),
      publicKey: map[DbColumns.publicKey] as String,
      createdAt: DateTime.parse(map[DbColumns.createdAt] as String),
      lastSeenAt: map[DbColumns.lastSeenAt] == null
          ? null
          : DateTime.parse(map[DbColumns.lastSeenAt] as String),
      revokedAt: map[DbColumns.revokedAt] == null
          ? null
          : DateTime.parse(map[DbColumns.revokedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbColumns.deviceId: deviceId,
      DbColumns.deviceName: deviceName,
      DbColumns.platform: platform.toDb(),
      DbColumns.publicKey: publicKey,
      DbColumns.createdAt: createdAt.toUtc().toIso8601String(),
      DbColumns.lastSeenAt: lastSeenAt?.toUtc().toIso8601String(),
      DbColumns.revokedAt: revokedAt?.toUtc().toIso8601String(),
    };
  }
}
