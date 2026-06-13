import 'package:cs_nerva_flutter_libs_android_armeabi_v7a/cs_nerva_flutter_libs_android_armeabi_v7a.dart';
import 'package:cs_nerva_flutter_libs_android_armeabi_v7a/cs_nerva_flutter_libs_android_armeabi_v7a_method_channel.dart';
import 'package:cs_nerva_flutter_libs_android_armeabi_v7a/cs_nerva_flutter_libs_android_armeabi_v7a_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCsNervaFlutterLibsAndroidArmeabiV7aPlatform
    with MockPlatformInterfaceMixin
    implements CsNervaFlutterLibsAndroidArmeabiV7aPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CsNervaFlutterLibsAndroidArmeabiV7aPlatform initialPlatform =
      CsNervaFlutterLibsAndroidArmeabiV7aPlatform.instance;

  test(
      '$MethodChannelCsNervaFlutterLibsAndroidArmeabiV7a is the default instance',
      () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelCsNervaFlutterLibsAndroidArmeabiV7a>(),
    );
  });

  test('getPlatformVersion', () async {
    final CsNervaFlutterLibsAndroidArmeabiV7aPlugin =
        CsNervaFlutterLibsAndroidArmeabiV7a();
    final fakePlatform = MockCsNervaFlutterLibsAndroidArmeabiV7aPlatform();
    CsNervaFlutterLibsAndroidArmeabiV7aPlatform.instance = fakePlatform;

    expect(
      await CsNervaFlutterLibsAndroidArmeabiV7aPlugin.getPlatformVersion(),
      '42',
    );
  });
}
