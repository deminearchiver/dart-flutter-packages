import 'package:material/src/material/flutter.dart';

const _kWidgetInspectorEnabled = kDebugMode;

/// Signature for a function that wraps a widget with another widget.
///
/// Used by [CombiningBuilder] to compose nested widgets around a child.
typedef CombinedWidgetBuilder = Widget Function(
  BuildContext context,
  Widget child,
);

/// A widget that composes a list of [builders] around a [child] widget.
///
/// The [builders] are applied from outermost (index `0`) to innermost (the last
/// element, which directly wraps [child]).
class const CombiningBuilder({
  super.key,

  /// Whether all [builders] receive this widget's [BuildContext].
  ///
  /// If `true`, every builder in [builders] shares this widget's [BuildContext]
  /// directly.
  ///
  /// If `false`, each builder receives a descendant [BuildContext] below the
  /// widgets built by preceding entries in [builders].
  required final bool useOuterContext,

  /// The builders to nest around [child], ordered from outermost to innermost.
  ///
  /// If empty, [child] is returned directly.
  required final List<CombinedWidgetBuilder> builders,

  /// The widget passed to the innermost builder in [builders].
  required final Widget child,
}) extends StatelessWidget {
  /// Creates a widget that composes [builders] around [child].
  this;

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
