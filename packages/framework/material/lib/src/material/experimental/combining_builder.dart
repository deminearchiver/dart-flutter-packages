import 'package:material/src/material/flutter.dart';

const _kWidgetInspectorEnabled = kDebugMode;

typedef CombinedWidgetBuilder = Widget Function(
  BuildContext context,
  Widget child,
);

class const CombiningBuilder({
  super.key,

  required final bool useOuterContext,

  required final List<CombinedWidgetBuilder> builders,

  /// The child widget to pass to the last of [builders].
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var result = child;
    if (useOuterContext) {
      for (var i = builders.length - 1; i >= 0; i--) {
        result = builders[i](context, result);
      }
    } else {
      for (var i = builders.length - 1; i >= 0; i--) {
        result = _CombinedBuilder(builder: builders[i], child: result);
        if (_kWidgetInspectorEnabled) {
          result = DisableWidgetInspectorScope(child: result);
        }
      }
    }
    return result;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        FlagProperty(
          "useOuterContext",
          value: useOuterContext,
          ifTrue: "using outer context",
          ifFalse: "using inner context",
        ),
      )
      ..add(IterableProperty<CombinedWidgetBuilder>("builders", builders));
  }
}

class const _CombinedBuilder({
  required final CombinedWidgetBuilder builder,
  required final Widget child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final result = builder(context, child);
    return _kWidgetInspectorEnabled
        ? EnableWidgetInspectorScope(child: result)
        : result;
  }
}
