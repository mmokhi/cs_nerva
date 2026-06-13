import 'cs_nerva_flutter_libs_android_x86_64_platform_interface.dart';

class CsNervaFlutterLibsAndroidX8664 {
  Future<String?> getPlatformVersion() {
    return CsNervaFlutterLibsAndroidX8664Platform.instance
        .getPlatformVersion();
  }
}
