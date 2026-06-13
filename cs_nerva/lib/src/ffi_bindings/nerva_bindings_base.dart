import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

import 'generated_bindings_nerva.g.dart';

String get _libName {
  if (Platform.isIOS || Platform.isMacOS) {
    return 'NervaWallet.framework/NervaWallet';
  } else if (Platform.isAndroid) {
    return 'libnerva_libwallet2_api_c.so';
  } else if (Platform.isWindows) {
    return 'nerva_libwallet2_api_c.dll';
  } else if (Platform.isLinux) {
    return 'nerva_libwallet2_api_c.so';
  } else {
    throw UnsupportedError(
      "Platform \"${Platform.operatingSystem}\" is not supported",
    );
  }
}

FfiNervaC? _cachedBindings;
FfiNervaC get bindings =>
    _cachedBindings ??= FfiNervaC(DynamicLibrary.open(_libName));

final defaultSeparatorStr = ";";
final defaultSeparator = defaultSeparatorStr.toNativeUtf8().cast<Char>();

String convertAndFree(Pointer<Utf8> stringPointer) {
  final value = stringPointer.toDartString();
  bindings.NERVA_free(stringPointer.cast());
  return value;
}
