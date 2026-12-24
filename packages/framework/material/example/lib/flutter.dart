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

// Third-party packages

export 'package:meta/meta.dart';
export 'package:layout/layout.dart';
export 'package:material/material.dart';
export 'package:motor/motor.dart';
export 'package:linked_layouts/linked_layouts.dart';
export 'package:touch_targets/touch_targets.dart';

// Adjacent libraries

// export 'assets/assets.gen.dart';
// export 'assets/fonts.dart';
// export 'assets/fonts.gen.dart';
// export 'components/buttons/buttons.dart';
// export 'components/combining_builder.dart';
// export 'components/inverse_center_optically.dart';
// export 'components/list_item.dart';
// export 'i18n/i18n.dart';
export 'theme/extended_color.dart';
export 'theme/legacy.dart';
export 'theme/static_colors.dart';
export 'theme/typography.dart';
export 'utils/extensions.dart';
export 'utils/predictive_back_gesture_detector.dart';
export 'utils/simulation_controller.dart';
export 'utils/sliver_dynamic_header_basic.dart';
export 'utils/velocity_tracker.dart';
export 'app_bar_with_search.dart';
export 'search_app_bar.dart';
export 'search_bar.dart';
