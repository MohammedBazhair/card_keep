import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:flutter_riverpod/misc.dart';

Future<List<Override>> getOverrides() async {
  final dbOverride = await getOverrideDatabase();
  return [dbOverride];
}
