import 'package:device_info_plus/device_info_plus.dart';
import 'package:hotely/core/models/device_info_model.dart';

class DeviceInfoService {
  static Future<DeviceInfoModel?> getDeviceInfo() async {
    final deviceInfoPlugin = DeviceInfoPlugin();
    final info = await deviceInfoPlugin.deviceInfo;

    // On Android
    if (info is AndroidDeviceInfo) {
      return DeviceInfoModel.fromJson({
        "deviceModel": info.model,
        "deviceFingerprint": info.fingerprint,
        "deviceBrand": info.brand,
        "deviceId": info.id,
        "deviceName": info.device,
        "deviceManufacturer": info.manufacturer,
        "deviceProduct": info.product,
        "deviceSerialNumber": "unknown",
      });
    }

    // On iOS
    if (info is IosDeviceInfo) {
      return DeviceInfoModel.fromJson({
        "deviceModel": info.utsname.machine,
        "deviceFingerprint": info.identifierForVendor ?? "",
        "deviceBrand": "Apple",
        "deviceId": info.identifierForVendor ?? "",
        "deviceName": info.name,
        "deviceManufacturer": "Apple",
        "deviceProduct": info.model,
        "deviceSerialNumber": "unknown",
      });
    }

    return null;
  }
}
