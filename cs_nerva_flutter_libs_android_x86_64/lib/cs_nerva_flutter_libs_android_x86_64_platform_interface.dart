import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'cs_nerva_flutter_libs_android_x86_64_method_channel.dart';

abstract class CsNervaFlutterLibsAndroidX8664Platform
    extends PlatformInterface {
  /// Constructs a CsNervaFlutterLibsAndroidX8664Platform.
  CsNervaFlutterLibsAndroidX8664Platform() : super(token: _token);

  static final Object _token = Object();

  static CsNervaFlutterLibsAndroidX8664Platform _instance =
      MethodChannelCsNervaFlutterLibsAndroidX8664();

  /// The default instance of [CsNervaFlutterLibsAndroidX8664Platform] to use.
  ///
  /// Defaults to [MethodChannelCsNervaFlutterLibsAndroidX8664].
  static CsNervaFlutterLibsAndroidX8664Platform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [CsNervaFlutterLibsAndroidX8664Platform] when
  /// they register themselves.
  static set instance(CsNervaFlutterLibsAndroidX8664Platform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
