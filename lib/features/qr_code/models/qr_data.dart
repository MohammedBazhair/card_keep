class QrData {
  QrData({required this.name, required this.qrCodeRaw});

  final String name;
  final String qrCodeRaw;

 static const int maxQrLength = 2000;

  bool isQrDataSafe() {
    return qrCodeRaw.trim().isNotEmpty && qrCodeRaw.length <= maxQrLength;
  }
}
