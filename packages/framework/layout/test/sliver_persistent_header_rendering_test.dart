// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:layout/src/layout/flutter.dart';
import 'package:flutter_test/flutter_test.dart';

import 'rendering_tester.dart';

void main() {
  TestRenderingFlutterBinding.ensureInitialized();

  // Regression test for https://github.com/flutter/flutter/issues/35426.
  test(
    'RenderSliverFloatingPersistentHeader maxScrollObstructionExtent is 0',
    () {
      final header = TestRenderSliverFloatingPersistentHeader(
        minExtentPrototype: RenderSizedBox(const Size(400.0, 100.0)),
        maxExtentPrototype: RenderSizedBox(const Size(400.0, 200.0)),
        child: RenderSizedBox(const Size(400.0, 100.0)),
      );
      final root = RenderViewport(
        crossAxisDirection: AxisDirection.right,
        offset: ViewportOffset.zero(),
        cacheExtent: 0,
        children: <RenderSliver>[header],
      );
      layout(root);

      expect(header.geometry!.maxScrollObstructionExtent, 0);
    },
  );

  test('RenderSliverFloatingPinnedPersistentHeader maxScrollObstructionExtent is minExtent', () {
    final header = TestRenderSliverFloatingPinnedPersistentHeader(
      minExtentPrototype: RenderSizedBox(const Size(400.0, 100.0)),
      maxExtentPrototype: RenderSizedBox(const Size(400.0, 200.0)),
      child: RenderSizedBox(const Size(400.0, 100.0)),
    );
    final root = RenderViewport(
      crossAxisDirection: AxisDirection.right,
      offset: ViewportOffset.zero(),
      cacheExtent: 0,
      children: <RenderSliver>[header],
    );
    layout(root);

    expect(header.geometry!.maxScrollObstructionExtent, 100.0);
  });

  test('RenderSliverPersistentHeader passes measured geometry to updateChild and lastGeometry', () {
    final minPrototype = RenderConstrainedBox(
      additionalConstraints: BoxConstraints.tight(const Size(400.0, 80.0)),
    );
    final maxPrototype = RenderConstrainedBox(
      additionalConstraints: BoxConstraints.tight(const Size(400.0, 220.0)),
    );
    final recordedGeometries = <SliverPersistentHeaderGeometry>[];
    final header = _RecordingRenderSliverPinnedPersistentHeader(
      minExtentPrototype: minPrototype,
      maxExtentPrototype: maxPrototype,
      child: RenderSizedBox(const Size(400.0, 220.0)),
      onUpdateChild: recordedGeometries.add,
    );
    expect(header.lastGeometry, SliverPersistentHeaderGeometry.zero);

    final offset = ViewportOffset.fixed(0.0);
    final root = RenderViewport(
      crossAxisDirection: AxisDirection.right,
      offset: offset,
      cacheExtent: 0,
      children: <RenderSliver>[header],
    );
    layout(root);

    const expectedInitial = SliverPersistentHeaderGeometry(
      minExtent: 80.0,
      maxExtent: 220.0,
      shrinkOffset: 0.0,
      overlapsContent: false,
    );
    expect(recordedGeometries, [expectedInitial]);
    expect(header.lastGeometry, expectedInitial);

    // Scroll partially; shrinkOffset should update while extents stay measured.
    offset.correctBy(60.0);
    root.markNeedsLayout();
    pumpFrame();

    const expectedScrolled = SliverPersistentHeaderGeometry(
      minExtent: 80.0,
      maxExtent: 220.0,
      shrinkOffset: 60.0,
      overlapsContent: false,
    );
    expect(recordedGeometries, [expectedInitial, expectedScrolled]);
    expect(header.lastGeometry, expectedScrolled);

    // Update prototype sizes; updateChild should receive the new extents.
    minPrototype.additionalConstraints = BoxConstraints.tight(
      const Size(400.0, 100.0),
    );
    maxPrototype.additionalConstraints = BoxConstraints.tight(
      const Size(400.0, 260.0),
    );
    pumpFrame();

    const expectedResized = SliverPersistentHeaderGeometry(
      minExtent: 100.0,
      maxExtent: 260.0,
      shrinkOffset: 60.0,
      overlapsContent: false,
    );
    expect(recordedGeometries, [
      expectedInitial,
      expectedScrolled,
      expectedResized,
    ]);
    expect(header.lastGeometry, expectedResized);
  });

  test('RenderSliverPersistentHeader asserts minExtent <= maxExtent before updateChild', () {
    var updateChildCalled = false;
    final header = _RecordingRenderSliverPinnedPersistentHeader(
      minExtentPrototype: RenderSizedBox(const Size(400.0, 200.0)),
      maxExtentPrototype: RenderSizedBox(const Size(400.0, 100.0)),
      child: RenderSizedBox(const Size(400.0, 100.0)),
      onUpdateChild: (_) => updateChildCalled = true,
    );
    final root = RenderViewport(
      crossAxisDirection: AxisDirection.right,
      offset: ViewportOffset.zero(),
      cacheExtent: 0,
      children: <RenderSliver>[header],
    );
    late List<FlutterErrorDetails> errors;
    layout(
      root,
      onErrors: () {
        errors = TestRenderingFlutterBinding.instance
            .takeAllFlutterErrorDetails()
            .toList();
      },
    );
    expect(errors, isNotEmpty);
    expect(
      errors.first.exceptionAsString(),
      contains('is less than its minExtent'),
    );
    expect(updateChildCalled, isFalse);
  });
}

class _RecordingRenderSliverPinnedPersistentHeader
    extends RenderSliverPinnedPersistentHeader {
  new({
    required RenderBox super.child,
    required RenderBox super.minExtentPrototype,
    required RenderBox super.maxExtentPrototype,
    required this.onUpdateChild,
  });

  final void Function(SliverPersistentHeaderGeometry geometry) onUpdateChild;

  @override
  void updateChild(SliverPersistentHeaderGeometry geometry) {
    onUpdateChild(geometry);
  }
}

class TestRenderSliverFloatingPersistentHeader
    extends RenderSliverFloatingPersistentHeader {
  TestRenderSliverFloatingPersistentHeader({
    required RenderBox super.child,
    required RenderBox super.minExtentPrototype,
    required RenderBox super.maxExtentPrototype,
  }) : super(vsync: null, showOnScreenConfiguration: null);
}

class TestRenderSliverFloatingPinnedPersistentHeader
    extends RenderSliverFloatingPinnedPersistentHeader {
  TestRenderSliverFloatingPinnedPersistentHeader({
    required RenderBox super.child,
    required RenderBox super.minExtentPrototype,
    required RenderBox super.maxExtentPrototype,
  }) : super(vsync: null, showOnScreenConfiguration: null);
}
