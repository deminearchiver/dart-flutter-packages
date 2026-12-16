// MIT License
// Copyright (c) 2019 Remi Rousselet
// Copyright (c) 2025 deminearchiver

import 'package:material/src/material/flutter.dart';
import 'package:nested/nested.dart' as nested;

/// A widget that simplifies writing deeply nested widget trees.
///
/// It relies on [SingleChildWidget], which has two primary concrete base
/// classes:
/// - [SingleChildStatelessWidget]
/// - [SingleChildStatefulWidget]
///
/// They are [SingleChildWidget] variants of [StatelessWidget] and
/// [StatefulWidget], respectively.
///
/// The difference between a standard widget and its single-child variant is
/// that the single-child variant implements [SingleChildStatelessWidget.buildWithChild]
/// or [SingleChildStateMixin.buildWithChild], which receives the injected
/// `child` as an explicit parameter:
///
/// ```dart
/// class MyWidget extends StatelessWidget {
///   const MyWidget({super.key, this.child});
///
///   final Widget? child;
///
///   @override
///   Widget build(BuildContext context) {
///     return SomethingWidget(child: child);
///   }
/// }
/// ```
///
/// Whereas a [SingleChildStatelessWidget] would be:
///
/// ```dart
/// class MyWidget extends SingleChildStatelessWidget {
///   const MyWidget({super.key, super.child});
///
///   @override
///   Widget buildWithChild(BuildContext context, Widget? child) {
///     return SomethingWidget(child: child);
///   }
/// }
/// ```
///
/// This allows `MyWidget` to be used both standalone:
///
/// ```dart
/// const MyWidget(
///   child: AnotherWidget(),
/// )
/// ```
///
/// and inside `children` of [Nested]:
///
/// ```dart
/// const Nested(
///   children: [
///     MyWidget(),
///     ...
///   ],
///   child: AnotherWidget(),
/// )
/// ```
///
/// Unchanged (`const` or identical) widgets in [children] are skipped during
/// rebuilds even when later widgets in [children] or [child] change.
class const Nested({
  super.key,

  /// The list of [SingleChildWidget]s to nest around [child], from outermost
  /// (index `0`) to innermost (index `children.length - 1`).
  final List<SingleChildWidget> children = const [],

  /// The innermost widget wrapped by [children].
  ///
  /// Ignored if this [Nested] is itself placed inside another [Nested]'s
  /// [children].
  final Widget? child,
}) extends StatelessWidget implements SingleChildWidget {
  /// Allows configuring [key], [children], and [child].
  this;

  @override
  NestedElement createElement() => NestedElement(this);

  @override
  @nonVirtual
  Widget build(BuildContext context) {
    throw StateError("Implemented internally.");
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      IterableProperty<SingleChildWidget>(
        "children",
        children,
        defaultValue: const <SingleChildWidget>[],
      ),
    );
  }
}

/// An [Element] that uses a [Nested] widget as its configuration.
class NestedElement(Nested super.widget)
    extends StatelessElement
    with SingleChildWidgetElementMixin {
  /// Creates an element that uses the given [Nested] widget as its
  /// configuration.
  this;

  Nested get _widget => super.widget as Nested;

  // One stable slot per child index.
  final _slots = <_NestedSlot>[];

  @override
  Widget build() {
    final children = _widget.children;
    final leaf = hasNestedChild ? nestedChild : _widget.child;

    if (children.isEmpty) {
      _slots.clear();
      return leaf ?? const SizedBox.shrink();
    }

    final count = children.length;

    // Drop trailing slots if children shrank.
    if (_slots.length > count) _slots.length = count;

    if (_slots.length < count) {
      final oldLength = _slots.length;
      final newSlots = List<_NestedSlot?>.filled(count - oldLength, null);
      var nextChild = leaf;
      for (var i = count - 1; i >= oldLength; i--) {
        final slot = _NestedSlot(
          owner: this,
          wrappedWidget: children[i],
          injectedChild: nextChild,
        );
        newSlots[i - oldLength] = slot;
        nextChild = slot.node;
      }
      for (final slot in newSlots) {
        _slots.add(slot!);
      }

      // Update pre-existing slots.
      for (var i = oldLength - 1; i >= 0; i--) {
        _slots[i].update(
          wrappedWidget: children[i],
          injectedChild: _slots[i + 1].node,
        );
      }
    } else {
      var nextChild = leaf;
      for (var i = count - 1; i >= 0; i--) {
        final slot = _slots[i]
          ..update(wrappedWidget: children[i], injectedChild: nextChild);
        nextChild = slot.node;
      }
    }

    return _slots.first.node;
  }

  @override
  void unmount() {
    _slots.clear();
    super.unmount();
  }
}

final class _NestedSlot({
  required final NestedElement owner,
  required var SingleChildWidget wrappedWidget,
  required var Widget? injectedChild,
}) {
  this {
    node = _NestedNode(slot: this);
  }

  late final _NestedNode node;
  final elements = <_NestedNodeElement>{};

  void update({
    required SingleChildWidget wrappedWidget,
    required Widget? injectedChild,
  }) {
    final wrappedChanged = this.wrappedWidget != wrappedWidget;
    final injectedChanged = this.injectedChild != injectedChild;
    if (!wrappedChanged && !injectedChanged) return;

    this.wrappedWidget = wrappedWidget;
    this.injectedChild = injectedChild;

    for (final element in elements) {
      element._notifySlotChanged(
        owner: owner,
        wrappedChanged: wrappedChanged,
        injectedChanged: injectedChanged,
      );
    }
  }
}

class const _NestedNode({required final _NestedSlot _slot})
    extends StatelessWidget {
  @override
  _NestedNodeElement createElement() => _NestedNodeElement(this);

  @override
  Widget build(BuildContext context) {
    throw StateError("Implemented internally.");
  }
}

class _NestedNodeElement(_NestedNode super.widget) extends StatelessElement {
  _NestedNode get _widget => super.widget as _NestedNode;

  _NestedSlot get _slot => _widget._slot;

  Widget? get injectedChild => _slot.injectedChild;

  // Last values delivered while active, used to detect slot updates that
  // occurred while inactive or when updateChild() short-circuits on identity.
  SingleChildWidget? _lastWrappedWidget;
  Widget? _lastInjectedChild;

  @override
  void mount(Element? parent, Object? newSlot) {
    super.mount(parent, newSlot);
    _slot.elements.add(this);
  }

  @override
  void activate() {
    super.activate();
    final slot = _slot;
    slot.elements.add(this);
    final wrappedChanged = _lastWrappedWidget != slot.wrappedWidget;
    final injectedChanged = _lastInjectedChild != slot.injectedChild;
    if (wrappedChanged || dirty) {
      markNeedsBuild();
    } else if (injectedChanged) {
      _lastInjectedChild = slot.injectedChild;
      _markChildNeedsBuild();
    }
  }

  @override
  void deactivate() {
    _slot.elements.remove(this);
    super.deactivate();
  }

  @override
  void unmount() {
    _slot.elements.remove(this);
    _lastWrappedWidget = null;
    _lastInjectedChild = null;
    super.unmount();
  }

  @override
  Widget build() {
    final slot = _slot;
    final wrapped = slot.wrappedWidget;
    _lastWrappedWidget = wrapped;
    _lastInjectedChild = slot.injectedChild;
    return wrapped;
  }

  @override
  void update(_NestedNode newWidget) {
    final oldSlot = _slot;
    final newSlot = newWidget._slot;
    if (!identical(oldSlot, newSlot)) {
      oldSlot.elements.remove(this);
      newSlot.elements.add(this);
    }
    super.update(newWidget);
  }

  @override
  void performRebuild() {
    final oldWrapped = _lastWrappedWidget;
    final oldInjected = _lastInjectedChild;
    Element? oldChild;
    visitChildren((element) => oldChild = element);

    super.performRebuild();

    // If updateChild() skipped updating oldChild because the wrapped widget
    // was identical, notify oldChild when injectedChild changed.
    if (oldChild != null &&
        oldWrapped == _lastWrappedWidget &&
        oldInjected != _lastInjectedChild) {
      visitChildren((element) {
        if (identical(element, oldChild)) element.markNeedsBuild();
      });
    }
  }

  void _notifySlotChanged({
    required NestedElement owner,
    required bool wrappedChanged,
    required bool injectedChanged,
  }) {
    // Guard against elements temporarily outside owner's subtree.
    if (!_isDescendantOf(owner)) return;

    if (wrappedChanged || dirty) {
      markNeedsBuild();
    } else if (injectedChanged) {
      _lastInjectedChild = _slot.injectedChild;
      _markChildNeedsBuild();
    }
  }

  void _markChildNeedsBuild() {
    var marked = false;
    visitChildren((element) {
      if (element is SingleChildWidgetElementMixin) {
        element.markNeedsBuild();
        marked = true;
      }
    });
    if (!marked) markNeedsBuild();
  }

  bool _isDescendantOf(Element target) {
    var result = false;
    visitAncestorElements((ancestor) {
      if (identical(ancestor, target)) {
        result = true;
        return false;
      }
      return ancestor.depth > target.depth;
    });
    return result;
  }
}

/// A [Widget] that takes a single descendant and can be used inside [Nested].
///
/// As opposed to [ProxyWidget], it may have a `build` method.
///
/// See also:
/// - [SingleChildStatelessWidget]
/// - [SingleChildStatefulWidget]
abstract class SingleChildWidget implements Widget {
  @override
  SingleChildWidgetElementMixin createElement();
}

/// A mixin for [ComponentElement] subclasses that receive an injected child
/// when placed inside [Nested.children].
mixin SingleChildWidgetElementMixin on ComponentElement {
  _NestedNodeElement? _nestedNode;

  /// Whether this element is directly mounted inside a [Nested] slot.
  @protected
  bool get hasNestedChild => _nestedNode != null;

  /// The child widget injected by the enclosing [Nested], or `null` if none.
  @protected
  Widget? get nestedChild => _nestedNode?.injectedChild;

  @override
  void mount(Element? parent, Object? newSlot) {
    _nestedNode = parent is _NestedNodeElement ? parent : null;
    super.mount(parent, newSlot);
  }

  @override
  void activate() {
    super.activate();
    final oldNestedNode = _nestedNode;
    _nestedNode = null;
    visitAncestorElements((ancestor) {
      if (ancestor is _NestedNodeElement) _nestedNode = ancestor;
      return false;
    });
    if (oldNestedNode != _nestedNode) markNeedsBuild();
  }

  @override
  void unmount() {
    _nestedNode = null;
    super.unmount();
  }
}

/// A [StatelessWidget] that implements [SingleChildWidget] and is therefore
/// compatible with [Nested].
///
/// Its [build] method must **not** be overridden. Instead override
/// [buildWithChild].
abstract class const SingleChildStatelessWidget({
  super.key,

  /// The widget below this widget in the tree when used standalone.
  final Widget? child,
}) extends StatelessWidget implements SingleChildWidget {
  /// Creates a widget that has at most one child widget.
  this;

  /// A [build] method that receives an extra `child` parameter.
  ///
  /// This method may be called with a `child` different from the parameter
  /// passed to the constructor of [SingleChildStatelessWidget].
  /// It may also be called again with a different `child`, without this widget
  /// being recreated.
  Widget buildWithChild(BuildContext context, Widget? child);

  @override
  SingleChildStatelessElement createElement() =>
      SingleChildStatelessElement(this);

  @override
  @nonVirtual
  Widget build(BuildContext context) => buildWithChild(context, child);
}

/// An [Element] that uses a [SingleChildStatelessWidget] as its configuration.
class SingleChildStatelessElement(SingleChildStatelessWidget super.widget)
    extends StatelessElement
    with SingleChildWidgetElementMixin {
  /// Creates an element that uses the given widget as its configuration.
  this;

  SingleChildStatelessWidget get _widget =>
      super.widget as SingleChildStatelessWidget;

  @override
  Widget build() => hasNestedChild
      ? _widget.buildWithChild(this, nestedChild)
      : super.build();
}

/// A [StatefulWidget] that is compatible with [Nested].
abstract class const SingleChildStatefulWidget({
  super.key,
  @override final Widget? child,
}) extends StatefulWidget implements SingleChildStatefulWidgetMixin {
  /// Creates a widget that has at most one child widget.
  this;

  @override
  SingleChildStatefulElement createElement() =>
      SingleChildStatefulElement(this);

  @override
  SingleChildState<SingleChildStatefulWidget> createState();
}

/// A [State] for [SingleChildStatefulWidget].
///
/// Do not override [build]; override [buildWithChild] instead.
abstract class SingleChildState<T extends SingleChildStatefulWidget>
    extends State<T>
    with SingleChildStateMixin<T>;

/// An [Element] that uses a [SingleChildStatefulWidget] or
/// [SingleChildStatefulWidgetMixin] as its configuration.
class SingleChildStatefulElement(SingleChildStatefulWidgetMixin super.widget)
    extends StatefulElement
    with SingleChildWidgetElementMixin {
  /// Creates an element that uses the given widget as its configuration.
  this;

  SingleChildStateMixin<SingleChildStatefulWidgetMixin> get _state =>
      super.state as SingleChildStateMixin<SingleChildStatefulWidgetMixin>;

  @override
  Widget build() =>
      hasNestedChild ? _state.buildWithChild(this, nestedChild) : super.build();
}

/// A [SingleChildWidget] that delegates its implementation to a callback.
///
/// It works like [Builder], but is compatible with [Nested].
class const SingleChildBuilder({
  super.key,

  /// Called to obtain the child widget.
  ///
  /// The `child` parameter may be different from the one passed to the
  /// constructor of [SingleChildBuilder].
  required final TransitionBuilder builder,
  super.child,
}) extends SingleChildStatelessWidget {
  /// Creates a widget that delegates its build to [builder].
  this;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) =>
      builder(context, child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<TransitionBuilder>("builder", builder));
  }
}

/// A mixin that makes a [StatelessWidget] subclass compatible with [Nested].
mixin SingleChildStatelessWidgetMixin on StatelessWidget
    implements SingleChildStatelessWidget {
  @override
  Widget? get child;

  @override
  SingleChildStatelessElement createElement() =>
      SingleChildStatelessElement(this);

  @override
  @nonVirtual
  Widget build(BuildContext context) => buildWithChild(context, child);
}

/// A mixin that makes a [StatefulWidget] subclass compatible with [Nested].
mixin SingleChildStatefulWidgetMixin on StatefulWidget
    implements SingleChildWidget {
  /// The widget below this widget in the tree when used standalone.
  Widget? get child;

  @override
  SingleChildStatefulElement createElement() =>
      SingleChildStatefulElement(this);

  @override
  SingleChildStateMixin<SingleChildStatefulWidgetMixin> createState();
}

/// A mixin for [State] subclasses paired with [SingleChildStatefulWidgetMixin].
///
/// Do not override [build]; override [buildWithChild] instead.
mixin SingleChildStateMixin<T extends SingleChildStatefulWidgetMixin>
    on State<T> {
  /// A [build] method that receives an extra `child` parameter.
  ///
  /// This method may be called with a `child` different from the parameter
  /// passed to the constructor of [SingleChildStatefulWidget] or
  /// [SingleChildStatefulWidgetMixin].
  /// It may also be called again with a different `child`, without this widget
  /// being recreated.
  Widget buildWithChild(BuildContext context, Widget? child);

  @override
  @nonVirtual
  Widget build(BuildContext context) => buildWithChild(context, widget.child);
}

/// A mixin that makes an [InheritedElement] subclass compatible with [Nested].
mixin SingleChildInheritedElementMixin
    on InheritedElement, SingleChildWidgetElementMixin {
  @override
  Widget build() {
    // Always invoke super.build() so InheritedElement subclasses that perform
    // work in build() run normally.
    final child = super.build();
    return hasNestedChild ? nestedChild ?? const SizedBox.shrink() : child;
  }
}

/// Adapts legacy `package:nested` [nested.SingleChildWidget]s for use inside
/// [Nested].
class const LegacyToNestedAdapter({
  super.key,

  /// Legacy `package:nested` widgets to nest around [child].
  final List<nested.SingleChildWidget> children = const [],
  super.child,
}) extends SingleChildStatelessWidget {
  /// Creates an adapter wrapping legacy `package:nested` [children].
  this;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) {
    final nonNullChild = child ?? const SizedBox.shrink();
    return children.isNotEmpty
        ? nested.Nested(children: children, child: nonNullChild)
        : nonNullChild;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      IterableProperty<nested.SingleChildWidget>(
        "children",
        children,
        defaultValue: const <nested.SingleChildWidget>[],
      ),
    );
  }
}

/// Adapts [SingleChildWidget]s from this library for use inside legacy
/// `package:nested`'s [nested.Nested].
class const NestedToLegacyAdapter({
  super.key,

  /// Widgets from this library to nest around the child widget.
  final List<SingleChildWidget> children = const [],
  super.child,
}) extends nested.SingleChildStatelessWidget {
  /// Creates an adapter wrapping [children] for use inside [nested.Nested].
  this;

  @override
  Widget buildWithChild(BuildContext context, Widget? child) =>
      Nested(children: children, child: child);

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      IterableProperty<SingleChildWidget>(
        "children",
        children,
        defaultValue: const <SingleChildWidget>[],
      ),
    );
  }
}
