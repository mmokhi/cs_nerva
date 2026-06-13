import 'cs_nerva_flutter_libs_android_arm64_v8a_platform_interface.dart';

class CsNervaFlutterLibsAndroidArm64V8a {
  Future<String?> getPlatformVersion() {
    return CsNervaFlutterLibsAndroidArm64V8aPlatform.instance
        .getPlatformVersion();
  }
}
