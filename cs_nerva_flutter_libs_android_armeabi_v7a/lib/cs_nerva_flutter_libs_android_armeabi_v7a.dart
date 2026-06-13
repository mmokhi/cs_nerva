import 'cs_nerva_flutter_libs_android_armeabi_v7a_platform_interface.dart';

class CsNervaFlutterLibsAndroidArmeabiV7a {
  Future<String?> getPlatformVersion() {
    return CsNervaFlutterLibsAndroidArmeabiV7aPlatform.instance
        .getPlatformVersion();
  }
}
