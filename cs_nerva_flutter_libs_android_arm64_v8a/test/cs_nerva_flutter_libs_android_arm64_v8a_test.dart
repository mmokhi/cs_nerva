import 'package:cs_nerva_flutter_libs_android_arm64_v8a/cs_nerva_flutter_libs_android_arm64_v8a.dart';
import 'package:cs_nerva_flutter_libs_android_arm64_v8a/cs_nerva_flutter_libs_android_arm64_v8a_method_channel.dart';
import 'package:cs_nerva_flutter_libs_android_arm64_v8a/cs_nerva_flutter_libs_android_arm64_v8a_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockCsNervaFlutterLibsAndroidArm64V8aPlatform
    with MockPlatformInterfaceMixin
    implements CsNervaFlutterLibsAndroidArm64V8aPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final CsNervaFlutterLibsAndroidArm64V8aPlatform initialPlatform =
      CsNervaFlutterLibsAndroidArm64V8aPlatform.instance;

  test(
      '$MethodChannelCsNervaFlutterLibsAndroidArm64V8a is the default instance',
      () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelCsNervaFlutterLibsAndroidArm64V8a>(),
    );
  });

  test('getPlatformVersion', () async {
    final CsNervaFlutterLibsAndroidArm64V8aPlugin =
        CsNervaFlutterLibsAndroidArm64V8a();
    final fakePlatform = MockCsNervaFlutterLibsAndroidArm64V8aPlatform();
    CsNervaFlutterLibsAndroidArm64V8aPlatform.instance = fakePlatform;

    expect(
      await CsNervaFlutterLibsAndroidArm64V8aPlugin.getPlatformVersion(),
      '42',
    );
  });
}
