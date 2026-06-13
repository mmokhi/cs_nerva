import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'cs_nerva_flutter_libs_android_armeabi_v7a_method_channel.dart';

abstract class CsNervaFlutterLibsAndroidArmeabiV7aPlatform
    extends PlatformInterface {
  /// Constructs a CsNervaFlutterLibsAndroidArmeabiV7aPlatform.
  CsNervaFlutterLibsAndroidArmeabiV7aPlatform() : super(token: _token);

  static final Object _token = Object();

  static CsNervaFlutterLibsAndroidArmeabiV7aPlatform _instance =
      MethodChannelCsNervaFlutterLibsAndroidArmeabiV7a();

  /// The default instance of [CsNervaFlutterLibsAndroidArmeabiV7aPlatform] to use.
  ///
  /// Defaults to [MethodChannelCsNervaFlutterLibsAndroidArmeabiV7a].
  static CsNervaFlutterLibsAndroidArmeabiV7aPlatform get instance =>
      _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CsNervaFlutterLibsAndroidArmeabiV7aPlatform] when
  /// they register themselves.
  static set instance(CsNervaFlutterLibsAndroidArmeabiV7aPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
