library;

// SDK packages

export 'package:flutter/foundation.dart' hide clampDouble;

export 'package:flutter/services.dart';

export 'package:flutter/physics.dart';

export 'package:flutter/rendering.dart'
    hide
        ChildLayoutHelper,
        FlexParentData,
        RenderFlex,
        RenderPadding,
        RenderSliverFloatingPersistentHeader,
        RenderSliverFloatingPinnedPersistentHeader,
        RenderSliverPersistentHeader,
        RenderSliverPinnedPersistentHeader,
        RenderSliverScrollingPersistentHeader;

export 'package:material_ui/material_ui.dart'
    hide
        // package:layout
        // ---
        Align,
        Center,
        Column,
        Expanded,
        Flex,
        Flexible,
        Padding,
        Row,
        SliverPersistentHeader,
        SliverPersistentHeaderDelegate,
        Spacer,
        // ---
        // package:material
        // ---
        DynamicSchemeVariant,
        // ---
        WidgetStateProperty,
        WidgetStatesConstraint,
        WidgetStateMap,
        WidgetStateMapper,
        WidgetStatePropertyAll,
        WidgetStatesController,
        // ---
        Material,
        MaterialType,
        // ---
        Icon,
        IconTheme,
        IconThemeData,
        // ---
        // Force migration to Material Symbols
        Icons,
        AnimatedIcons,
        // ---
        CircularProgressIndicator,
        LinearProgressIndicator,
        ProgressIndicator,
        // ---
        Checkbox,
        CheckboxTheme,
        CheckboxThemeData,
        // ---
        Switch,
        SwitchTheme,
        SwitchThemeData,
        // ---
        CornerRounding,
        RoundedPolygon,
        MaterialShapes,
        MaterialShapeBorder,
        // ---
        LoadingIndicator,
        LoadingIndicatorTheme,
        LoadingIndicatorThemeData;

// Synchronized packages
export 'package:layout/layout.dart';

// Third-party packages
export 'package:meta/meta.dart';
export 'package:motor/motor.dart';

// Own exports
export 'package:material/material.dart';
