import 'package:cs_nerva_flutter_libs_platform_interface/method_channel_cs_nerva_flutter_libs.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group("$MethodChannelCsNervaFlutterLibs", () {
    const channel = MethodChannel("cs_nerva_flutter_libs");
    MethodCall? call;

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        call = methodCall;
        return null;
      },
    );

    final MethodChannelCsNervaFlutterLibs launcher =
        MethodChannelCsNervaFlutterLibs();

    tearDown(() {
      call = null;
    });

    test("getPlatformVersion", () async {
      await launcher.getPlatformVersion();
      expect(
        call,
        isMethodCall("getPlatformVersion", arguments: null),
      );
    });
  });
}
