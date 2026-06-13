import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'method_channel_cs_nerva_flutter_libs.dart';

abstract class CsNervaFlutterLibsPlatform extends PlatformInterface {
  /// Constructs a CsNervaFlutterLibsPlatformInterfacePlatform.
  CsNervaFlutterLibsPlatform() : super(token: _token);

  static final Object _token = Object();

  static CsNervaFlutterLibsPlatform _instance =
      MethodChannelCsNervaFlutterLibs();

  /// The default instance of [CsNervaFlutterLibsPlatform] to use.
  ///
  /// Defaults to [MethodChannelCsNervaFlutterLibs].
  static CsNervaFlutterLibsPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CsNervaFlutterLibsPlatform] when
  /// they register themselves.
  static set instance(CsNervaFlutterLibsPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion();
}
