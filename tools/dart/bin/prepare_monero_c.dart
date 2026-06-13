import 'dart:io';

import '../env.dart';
import '../util.dart';

void main() async {
  await createBuildDirs();

  final moneroCDir = Directory(envMoneroCDir);
  if (moneroCDir.existsSync()) {
    // TODO: something?
    l("monero_c dir already exists");
    return;
  } else {
    // Change directory to BUILD_DIR
    Directory.current = envBuildDir;

    // Clone the monero_c repository
    await runAsync('git', ['clone', kMoneroCRepo]);

    // Change directory to MONERO_C_DIR
    Directory.current = moneroCDir;

    // Checkout the configured ref (branch tip in dev, or pinned sha) and reset
    await runAsync('git', ['checkout', kMoneroCRef]);
    await runAsync('git', ['reset', '--hard']);

    // Update submodules
    await runAsync('git', [
      'submodule',
      'update',
      '--init',
      '--force',
      '--recursive',
    ]);

    // Apply patches
    await runAsync('./apply_patches.sh', ['monero']);
    await runAsync('./apply_patches.sh', ['nerva']);

    // Optional AV (antivirus false-positive) patches — only applied if present
    // (Windows-specific; not required for nerva builds).
    for (final name in ['fix-monero-av.patch', 'fix-nerva-av.patch']) {
      final p = '$envProjectDir/patches/$name';
      if (File(p).existsSync()) {
        l('Applying $name to monero_c...');
        await runAsync('git', ['apply', '--whitespace=nowarn', p]);
      } else {
        l('Skipping $name (not present).');
      }
    }

    // Nerva build fix (applied inside the nerva submodule), if present.
    final nervaBuildPatch =
        '$envProjectDir/patches/device_io_dummy-condition-variables.patch';
    if (File(nervaBuildPatch).existsSync()) {
      Directory.current = Directory('$envMoneroCDir/nerva');
      l('Applying device_io_dummy-condition-variables.patch to nerva...');
      await runAsync('git', ['apply', '--whitespace=nowarn', nervaBuildPatch]);
    }
  }
}
