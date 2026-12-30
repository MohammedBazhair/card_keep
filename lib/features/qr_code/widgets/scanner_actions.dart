import 'package:card_keep/core/constants/log.dart';
import 'package:card_keep/core/theme/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/qr_providers.dart';
import 'filled_icon_button.dart';

class ScannerActions extends StatelessWidget {
  const ScannerActions({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        child: Row(
          spacing: 22,
          children: [
            const BackButton(color: Colors.white),
            const Spacer(),
            Consumer(
              builder: (_, ref, _) {
                final isFrontCamera = ref.watch(
                  qrControllerProvider.select(
                    (s) => s.scannerState.isFrontCamera,
                  ),
                );
                return FilledIconButton(
                  onPressed: ref
                      .read(qrControllerProvider.notifier)
                      .switchCamera,
                  iconData: Icons.flip_camera_android_rounded,
                  backgroundColor: isFrontCamera
                      ? AppColors.primary.withValues(alpha: 0.8)
                      : null,
                );
              },
            ),
            Consumer(
              builder: (_, ref, _) {
                final isFlashOn = ref.watch(
                  qrControllerProvider.select((s) => s.scannerState.isFlashOn),
                );
                Logger.log(message: isFlashOn.toString());
                return FilledIconButton(
                  onPressed: ref
                      .read(qrControllerProvider.notifier)
                      .toggleFlash,
                  iconData: isFlashOn
                      ? Icons.flash_on_rounded
                      : Icons.flash_off_outlined,
                  backgroundColor: isFlashOn
                      ? AppColors.primary.withValues(alpha: 0.8)
                      : null,
                );
              },
            ),
           
            const Spacer(),
            const AbsorbPointer(child: BackButton(color: Colors.transparent)),
          ],
        ),
      ),
    );
  }
}
