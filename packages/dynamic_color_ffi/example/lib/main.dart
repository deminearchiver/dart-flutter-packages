import 'package:dynamic_color_ffi/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: .new(
      colorScheme: DynamicColor.dynamicColorSchemeWithFallback(
        .withDefaults(isDark: false),
      ).toColorScheme(),
    ),
    darkTheme: .new(
      colorScheme: DynamicColor.dynamicColorSchemeWithFallback(
        .withDefaults(isDark: true),
      ).toColorScheme(),
    ),
    home: const ExampleView(),
  );
}

class ExampleView extends StatefulWidget {
  const new({super.key});

  @override
  State<ExampleView> createState() => _ExampleViewState();
}

class _ExampleViewState extends State<ExampleView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FilledButton.tonal(
          onPressed: () {},
          child: Text("${DynamicColor.isDynamicColorAvailable}"),
        ),
      ),
    );
  }
}
