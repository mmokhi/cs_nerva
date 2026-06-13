import 'dart:io';

// Nerva builds use the fork that carries the `nerva` target (submodule,
// nerva_libwallet2_api_c wrapper, patches/nerva, scripts). Upstream
// MrCyjaneK/monero_c has no nerva target.
const kMoneroCRepo = "https://github.com/mmokhi/monero_c";
// A git ref in kMoneroCRepo to build against. May be:
//   - a BRANCH (dev default: "nerva") -> always tracks the branch tip, so no
//     constant re-bumping while monero_c iterates; or
//   - a full commit SHA -> reproducible, pin this for releases.
// The `nerva` branch builds green on ALL platforms (linux-x86_64, android
// arm64-v8a/armeabi-v7a, macOS arm64, iOS arm64), hermetic-free (no simplybs).
const kMoneroCRef = "nerva";

final envProjectDir = File.fromUri(
  Platform.script,
).parent.parent.parent.parent.path;

String get envToolsDir => "$envProjectDir${Platform.pathSeparator}tools";
String get envBuildDir => "$envProjectDir${Platform.pathSeparator}build";
String get envMoneroCDir => "$envBuildDir${Platform.pathSeparator}monero_c";
String get envOutputsDir =>
    "$envProjectDir${Platform.pathSeparator}built_outputs";
