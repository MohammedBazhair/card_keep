import 'dart:io';

import 'package:card_keep/features/sync/services/device_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final deviceAuthenticatorProvider = Provider<DeviceAuthenticator>((ref) {
  final deviceService = ref.read(deviceServiceProvider);

  return DeviceAuthenticator(deviceService: deviceService);
});

class DeviceAuthenticator {
  const DeviceAuthenticator({required this.deviceService});

  final DeviceService deviceService;

  /// تعيد deviceId للجهاز المقترن مسبقاً إذا نجح التحقق، أو null إذا فشل.
  Future<String?> authenticate(HttpRequest request) async {
    final deviceId = request.headers.value('x-device-id')?.trim();
    final token = request.headers.value('x-sync-token')?.trim();

    if (deviceId == null ||
        deviceId.isEmpty ||
        token == null ||
        token.isEmpty) {
      return null;
    }

    return _verifyDeviceToken(deviceId: deviceId, token: token);
  }

  Future<String?> _verifyDeviceToken({
    required String deviceId,
    required String token,
  }) async {
    final pairedDevice = await deviceService.getDevice(deviceId);
    if (pairedDevice == null) return null;

    if (pairedDevice.publicKey != token) return null;

    return deviceId;
  }
}
