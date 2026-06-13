import 'package:cs_nerva_flutter_libs_platform_interface/cs_nerva_flutter_libs_platform_interface.dart';
import 'package:flutter/services.dart';

const _channel = MethodChannel('cs_nerva_flutter_libs_windows');

class CsNervaFlutterLibsWindows extends CsNervaFlutterLibsPlatform {
  /// Registers this class as the default instance of [CsNervaFlutterLibsPlatform].
  static void registerWith() {
    CsNervaFlutterLibsPlatform.instance = CsNervaFlutterLibsWindows();
  }

  @override
  Future<String?> getPlatformVersion() async {
    final version = await _channel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
