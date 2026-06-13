import 'package:cs_nerva_flutter_libs_android_x86_64/cs_nerva_flutter_libs_android_x86_64.dart';
import 'package:cs_nerva_flutter_libs_android_x86_64/cs_nerva_flutter_libs_android_x86_64_method_channel.dart';
import 'package:cs_nerva_flutter_libs_android_x86_64/cs_nerva_flutter_libs_android_x86_64_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCsNervaFlutterLibsAndroidX8664Platform
    with MockPlatformInterfaceMixin
    implements CsNervaFlutterLibsAndroidX8664Platform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CsNervaFlutterLibsAndroidX8664Platform initialPlatform =
      CsNervaFlutterLibsAndroidX8664Platform.instance;

  test('$MethodChannelCsNervaFlutterLibsAndroidX8664 is the default instance',
      () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelCsNervaFlutterLibsAndroidX8664>(),
    );
  });

  test('getPlatformVersion', () async {
    final CsNervaFlutterLibsAndroidX8664Plugin =
        CsNervaFlutterLibsAndroidX8664();
    final fakePlatform = MockCsNervaFlutterLibsAndroidX8664Platform();
    CsNervaFlutterLibsAndroidX8664Platform.instance = fakePlatform;

    expect(
      await CsNervaFlutterLibsAndroidX8664Plugin.getPlatformVersion(),
      '42',
    );
  });
}
