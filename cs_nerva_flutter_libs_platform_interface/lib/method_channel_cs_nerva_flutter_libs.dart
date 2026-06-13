import 'package:flutter/services.dart';

import 'cs_nerva_flutter_libs_platform_interface.dart';

const _channel = MethodChannel('cs_nerva_flutter_libs');

class MethodChannelCsNervaFlutterLibs extends CsNervaFlutterLibsPlatform {
  @override
  Future<String?> getPlatformVersion() async {
    final version = await _channel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
