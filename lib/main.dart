import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app_core_providers.dart';
import 'app/initialize_app.dart';
import 'app/main_app.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeApp();

  runApp(
    ProviderScope(overrides: await getOverrides(), child: const MainApp()),
  );
}
