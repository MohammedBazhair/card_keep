import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:card_keep/app/app_core_providers.dart';
import 'package:card_keep/core/constants/log.dart';
import 'package:card_keep/core/models/device_authenticator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sync_change.dart';
import 'sync_apply_service.dart';
import 'sync_change_service.dart';


final syncServerServiceProvider = Provider<SyncServerService>((ref) {
  final currentDeviceId = ref.watch(currentDeviceIdProvider);
  final syncChangeService = ref.read(syncChangeServiceProvider);
  final syncApplyService = ref.read(syncApplyServiceProvider);
  final deviceAuthenticator = ref.read(deviceAuthenticatorProvider);

  return SyncServerService(
    currentDeviceId: currentDeviceId,
    deviceAuthenticator: deviceAuthenticator,
    syncChangeService: syncChangeService,
    syncApplyService: syncApplyService,
  );
});

class SyncServerService {
  SyncServerService({
    required this.currentDeviceId,
    required this.deviceAuthenticator,
    required this.syncChangeService,
    required this.syncApplyService,
  });

  final SyncChangeService syncChangeService;
  final SyncApplyService syncApplyService;
  final String currentDeviceId;
  final DeviceAuthenticator deviceAuthenticator;

  HttpServer? _server;
  StreamSubscription<HttpRequest>? _subscription;

  static const int defaultPort = 8765;
  static const int maxRequestBytes = 1024 * 1024;

  bool get isRunning => _server != null;

  /// تشغيل الخادم على جميع واجهات الشبكة المحلية.
  Future<int> start({int port = defaultPort}) async {
    if (isRunning) {
      throw StateError('Sync server is already running.');
    }

    _server = await HttpServer.bind(
      InternetAddress.anyIPv4,
      port,
      shared: true,
    );

    _subscription = _server?.listen(
      _handleRequest,
      onError: (Object error) {
        Logger.log(error: error);
      },
    );

    return _server!.port;
  }

  /// استقبال طلبات HTTP وتوجيهها.
  Future<void> _handleRequest(HttpRequest request) async {
    try {
      request.response.headers.contentType = ContentType.json;

      if (request.method == 'GET' && request.uri.path == '/sync/changes') {
        await _handleGetChanges(request);
        return;
      }

      if (request.method == 'POST' &&
          request.uri.path == '/sync/changes/apply') {
        await _handleApplyChanges(request);
        return;
      }

      await _respond(request.response, HttpStatus.notFound, {
        'error': 'Endpoint not found.',
      });
    } catch (error, stackTrace) {
      Logger.log(error: error, stackTrace: stackTrace);

      try {
        await _respond(request.response, HttpStatus.internalServerError, {
          'error': 'Internal server error.',
        });
      } catch (e) {
        // إذا كان الاتصال قد أُغلق أو أُرسلت البيانات مسبقاً، نتجاهل خطأ الإغلاق
        await request.response.detachSocket();
      }
    }
  }

  /// جلب التغييرات التي لم يستلمها الجهاز المتصل.
  Future<void> _handleGetChanges(HttpRequest request) async {
    final remoteDeviceId = await _authenticate(request);

    if (remoteDeviceId == null) return;

    final changes = await syncChangeService.getChangesNotReceivedBy(
      remoteDeviceId,
    );

    await _respond(request.response, HttpStatus.ok, {
      'changes': changes.map((change) => change.toMap()).toList(),
    });
  }

  /// استقبال تغييرات الجهاز الآخر وتطبيقها.
  Future<void> _handleApplyChanges(HttpRequest request) async {
    final remoteDeviceId = await _authenticate(request);

    if (remoteDeviceId == null) return;

    final body = await utf8.decoder.bind(request).join();

    if (utf8.encode(body).length > maxRequestBytes) {
      await _respond(request.response, HttpStatus.requestEntityTooLarge, {
        'error': 'Request is too large.',
      });
      return;
    }

    final decoded = jsonDecode(body);

    if (decoded is! Map<String, dynamic> || decoded['changes'] is! List) {
      await _respond(request.response, HttpStatus.badRequest, {
        'error': 'Invalid request body.',
      });
      return;
    }

    final rawChanges = decoded['changes'] as List;

    if (rawChanges.length > 100) {
      await _respond(request.response, HttpStatus.badRequest, {
        'error': 'Too many changes in one request.',
      });
      return;
    }

    final appliedIds = <String>[];
    final duplicateIds = <String>[];

    for (final rawChange in rawChanges) {
      if (rawChange is! Map<String, dynamic>) {
        throw const FormatException('Invalid change format.');
      }

      final change = SyncChange.fromMap(rawChange);

      // يجب أن يكون مصدر التغيير هو الجهاز الذي تم التحقق منه.
      if (change.originDeviceId != remoteDeviceId) {
        throw const FormatException('Invalid change origin.');
      }

      final applied = await syncApplyService.applyChange(
        change: change,
        currentDeviceId: currentDeviceId,
      );

      if (applied) {
        appliedIds.add(change.changeId);
      } else {
        duplicateIds.add(change.changeId);
      }
    }

    await _respond(request.response, HttpStatus.ok, {
      'applied': appliedIds,
      'duplicates': duplicateIds,
    });
  }

  /// التحقق من هوية الجهاز المتصل.
  Future<String?> _authenticate(HttpRequest request) async {
    final deviceId = await deviceAuthenticator.authenticate(request);

    if (deviceId != null) return deviceId;

   await _respond(request.response, HttpStatus.unauthorized, {
      'error': 'Authentication failed.',
    });

    return null;
  }

  /// إرسال استجابة JSON.
  Future<void> _respond(
    HttpResponse response,
    int statusCode,
    Map<String, dynamic> data,
  ) async {
    response.statusCode = statusCode;
    response.write(jsonEncode(data));
    await response.close();
  }

  /// إيقاف الخادم.
  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;

    await _server?.close(force: true);
    _server = null;
  }
}
