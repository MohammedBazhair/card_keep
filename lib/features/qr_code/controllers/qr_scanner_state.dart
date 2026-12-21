class QrScannerState {
  QrScannerState({
    this.isFlashOn = false,
    this.isFrontCamera = false,
    this.canScan = true,
  });

  bool isFlashOn;
  bool isFrontCamera;
  bool canScan;

  QrScannerState copyWith({
    bool? isFlashOn,
    bool? isFrontCamera,
    bool? canScan,
  }) {
    return QrScannerState(
      isFlashOn: isFlashOn ?? this.isFlashOn,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      canScan: canScan ?? this.canScan,
    );
  }
}
