import 'dart:io';

import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> arguments) async {
  final packageRoot = Platform.script.resolve("../");
  await JniGenerator(
    input: .new(
      sourcePath: [packageRoot.resolve("android/src/main/kotlin")],
      classes: [
        "io.qzz.deminearchiver.dynamic_color_ffi.DynamicColorPlugin",
        "io.qzz.deminearchiver.dynamic_color_ffi.DynamicTonalPalette",
        "io.qzz.deminearchiver.dynamic_color_ffi.DynamicColorScheme",
      ],
      androidSdk: .new(
        addGradleDeps: true,
        androidExample: packageRoot.resolve("example/"),
      ),
    ),
    output: .new(
      dart: .new(
        path: packageRoot.resolve("lib/src/android/jni_bindings.g.dart"),
        structure: .singleFile,
      ),
      generateStubs: false,
    ),
    visitors: [
      .new(
        field: (node) {
          // Exclude INSTANCE (object) / Companion (companion object) / TAG (log)
          // fields. It has been decided to treat these fields as internal.
          const exclude = <String>["INSTANCE", "Companion", "TAG"];
          if (exclude.any(
            (name) => node.name == name || node.originalName == name,
          )) {
            node.isIncluded = false;
          }
        },
        method: (node) {
          if (node.isConstructor) {
            node.isIncluded = false;
          }
        },
      ),
    ],
  ).generate();
}
