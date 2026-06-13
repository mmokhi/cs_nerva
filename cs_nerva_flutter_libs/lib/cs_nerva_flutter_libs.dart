import 'package:cs_nerva_flutter_libs_platform_interface/cs_nerva_flutter_libs_platform_interface.dart';

class CsNervaFlutterLibs {
  Future<String?> getPlatformVersion() {
    return CsNervaFlutterLibsPlatform.instance.getPlatformVersion();
  }
}
