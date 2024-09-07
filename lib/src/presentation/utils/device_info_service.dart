import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
/// Obtenir la marque et le modèle du téléphone en ajoutant device_info_plus sur pubspec.yaml

class DeviceInfoService {
  static final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();

  static Future<Map<String, String>> getDeviceInfo() async {
    String deviceModel;
    String deviceBrand;

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await _deviceInfoPlugin.androidInfo;
      deviceModel = androidInfo.model ?? "Unknown";
      deviceBrand = androidInfo.brand ?? "Unknown";
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await _deviceInfoPlugin.iosInfo;
      deviceModel = iosInfo.utsname.machine ?? "Unknown";
      deviceBrand = "Apple";
    } else {
      // Autres plateformes ou valeurs par défaut
      deviceModel = "Unknown";
      deviceBrand = "Unknown";
    }

    return {"Device-Model": deviceModel, "Device-Brand": deviceBrand};
  }
}
