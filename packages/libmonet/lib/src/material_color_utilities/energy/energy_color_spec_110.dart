part of 'energy_color_spec.dart';

/// Refined implementation of Energy Color Generation (Version 1.1.0).
final class const EnergyColorSpec110() implements EnergyColorSpec {
  static const _chromaEpsilon = 0.5;

  @override
  List<Hct> withAccents(
    Hct baseColor,
    Hct primaryColor,
    Hct secondaryColor,
    Hct tertiaryColor,
    Hct surfaceColor, {
    required bool isBaseline,
    BaseColorRole? baseColorRole,
  }) {
    final lowChromaAccents =
        primaryColor.chroma < 4.0 || tertiaryColor.chroma < 4.0;
    final isDark = surfaceColor.tone <= 50.0;
    var endHue = 0.0;
    var middleHue = 0.0;

    final isSurface = baseColorRole == null
        ? _isSurfaceLike(baseColor, surfaceColor)
        : baseColorRole == .surface;

    final isTertiary = baseColorRole == null
        ? _isTertiaryLike(baseColor, primaryColor, tertiaryColor)
        : baseColorRole == .tertiary;

    final (midHueShift, endHueShift, surfaceHueShift) = _getHueShifts(
      baseColor.hue,
      isBaseline,
      isTertiary,
    );

    final distPrimaryTertiary = MathUtils.differenceDegrees(
      primaryColor.hue,
      tertiaryColor.hue,
    );
    final rangeExists = distPrimaryTertiary > 10.0;

    double hueDir = MathUtils.rotationDirection(
      primaryColor.hue,
      tertiaryColor.hue,
    );

    if (isBaseline) {
      hueDir *= isTertiary ? -4.3 : -1.0;
    } else if (baseColorRole != null) {
      hueDir *= isTertiary ? -1.0 : 1.0;
    } else {
      hueDir *= isTertiary && rangeExists ? -1.0 : 1.0;
    }

    if (isSurface) {
      if (isBaseline) {
        middleHue = isDark ? 262.0 : 239.0;
        endHue = isDark ? 268.0 : 260.0;
      } else {
        middleHue = primaryColor.hue + surfaceHueShift * hueDir * 0.75;
        endHue = primaryColor.hue + surfaceHueShift * hueDir;
      }
    } else {
      if (isBaseline) {
        if (isTertiary) {
          middleHue = baseColor.hue + midHueShift * hueDir;
          endHue = baseColor.hue + endHueShift * hueDir;
        } else {
          if (baseColor.hue < 240.0) {
            middleHue = baseColor.hue + 15.0;
            endHue = 269.0;
          } else if (baseColor.hue < 250.0) {
            middleHue = baseColor.hue + 8.0;
            endHue = 269.0;
          } else if (baseColor.hue < 262.0) {
            middleHue = baseColor.hue + 12.0;
            endHue = isDark ? 255.0 : 251.0;
          } else {
            middleHue = baseColor.hue + midHueShift;
            endHue = baseColor.hue + endHueShift;
          }
        }
      } else {
        middleHue = baseColor.hue + midHueShift * hueDir;
        endHue = baseColor.hue + endHueShift * hueDir;
      }
    }

    final effectiveBaseColorRole =
        baseColorRole ??
        (isTertiary ? .tertiary : (isSurface ? .surface : .others));
    final endColor = _energyEndColor(
      baseColor,
      MathUtils.sanitizeDegrees(endHue),
      isDark,
      isBaseline,
      lowChromaAccents,
      effectiveBaseColorRole,
    );
    final middleColor = _energyMiddleColor(
      baseColor,
      endColor,
      isDark,
      MathUtils.sanitizeDegrees(middleHue),
      isBaseline,
    );

    // Attach complement colors if it's a surface color.
    final energyColors = <Hct>[middleColor, endColor];

    if (isSurface) {
      final complementColors = _calculateEnergyColorsForComplement(
        middleColor,
        endColor,
        isBaseline,
        isDark,
        baseColor,
        primaryColor.hue,
        tertiaryColor.hue,
        lowChromaAccents,
      );
      energyColors.addAll(complementColors);
    }

    if (lowChromaAccents) {
      final grayscaleColors = <Hct>[];
      for (final color in energyColors) {
        grayscaleColors.add(.from(color.hue, 0.0, color.tone));
      }
      return grayscaleColors;
    }

    return energyColors;
  }

  @override
  List<Hct> withHueRotations(
    Hct baseColor,
    bool isDark,
    double rotationDirection,
    double endHueRotation,
    double middleHueRotation,
  ) {
    final direction = rotationDirection.sign;
    final endHue = MathUtils.sanitizeDegrees(
      baseColor.hue + endHueRotation * direction,
    );
    final middleHue = MathUtils.sanitizeDegrees(
      baseColor.hue + middleHueRotation * direction,
    );
    return withHueValues(baseColor, isDark, endHue, middleHue);
  }

  @override
  List<Hct> withHueValues(
    Hct baseColor,
    bool isDark,
    double endHue,
    double middleHue,
  ) {
    final endColor = _energyEndColor(
      baseColor,
      endHue,
      isDark,
      false,
      false,
      null,
    );
    final middleColor = _energyMiddleColor(
      baseColor,
      endColor,
      isDark,
      middleHue,
      false,
    );
    return [middleColor, endColor];
  }

  static (double midHueShift, double endHueShift, double surfaceHueShift)
  _getHueShifts(double hue, bool isBaseline, bool isTertiary) {
    final shiftAdjust = isBaseline
        ? switch (hue) {
            <= 170.0 => 1.0,
            <= 240.0 => 2.0,
            <= 265.0 => 1.7,
            _ => 1.0,
          }
        : switch (hue) {
            <= 37.0 => 1.5,
            <= 97.0 => 1.25,
            <= 160.0 => 0.48,
            <= 203.0 => 1.86,
            <= 277.0 => 1.14,
            <= 332.0 => 1.0,
            _ => 1.25,
          };

    var midHueShift = 0.0;
    var endHueShift = 0.0;
    var surfaceHueShift = 0.0;

    if (isBaseline) {
      if (isTertiary) {
        endHueShift = 16.0 * shiftAdjust;
        midHueShift = 0.25 * endHueShift;
      } else {
        endHueShift = -22.0;
        midHueShift = 4.0;
      }
      surfaceHueShift = 10.0;
    } else {
      midHueShift = 10.0 * shiftAdjust;
      endHueShift = 21.0 * shiftAdjust;
      surfaceHueShift = 15.0;
    }

    return (midHueShift, endHueShift, surfaceHueShift);
  }

  /// Generates the Energy End color given the base color and parameters.
  static Hct _energyEndColor(
    Hct baseColor,
    double endHue,
    bool isDark,
    bool isBaseline,
    bool lowChromaAccents,
    BaseColorRole? colorRole,
  ) {
    double tone = baseColor.tone;
    double chroma = baseColor.chroma;

    if (baseColor.tone <= 20.0) {
      // Case A
      tone = baseColor.tone + (baseColor.tone < 13.0 ? 48.0 : 40.0);
      if (isBaseline) {
        tone = math.max(baseColor.tone + 48.0, 61.0);
      }
      chroma = baseColor.chroma * 3.0;
      if (colorRole != null) {
        if (baseColor.chroma < 4.0) {
          chroma = MathUtils.clamp(chroma, 20.0, 70.0);
        } else {
          chroma = MathUtils.clamp(chroma, baseColor.chroma + 25.0, 70.0);
        }
      }
      if (isBaseline) {
        chroma = 58.0;
      }
    } else if (baseColor.tone < 86.0) {
      // Case B
      tone = math.min(
        97.0,
        baseColor.tone +
            (baseColor.tone < 42.0 ? (isBaseline ? 32.0 : 30.0) : 40.0),
      );
      final chromaInterim = math.max(28.0, baseColor.chroma * 2.0);
      chroma = math.min(chromaInterim, 60.0);
      if (isBaseline) {
        chroma = isDark ? 59.0 : 51.0;
      }
      final temp = Hct.from(endHue, chroma, tone);
      if (temp.chroma < chroma - _chromaEpsilon || lowChromaAccents) {
        var targetChromaValue = 60.0;
        if (isBaseline) {
          targetChromaValue = isDark ? 59.0 : 51.0;
        }
        tone = _findClosestTone(endHue, targetChromaValue, tone);
        if (isDark) {
          tone = math.max(tone, baseColor.tone - (isBaseline ? 24.0 : 16.0));
        } else {
          tone = math.max(tone, baseColor.tone + 6.0);
        }
        if (baseColor.tone < 73.0) {
          tone = math.max(
            tone,
            isDark ? baseColor.tone + 10.0 : baseColor.tone + 8.0,
          );
        }
        if (isBaseline && colorRole == .tertiary) {
          if (baseColor.tone < 42.0) {
            tone = isDark ? baseColor.tone + 35.0 : baseColor.tone + 26.0;
          } else if (baseColor.tone < 82.0) {
            tone = isDark ? baseColor.tone + 7.0 : baseColor.tone + 9.0;
          } else {
            tone = isDark ? baseColor.tone - 16.0 : baseColor.tone + 6.0;
          }
        }
      }
    } else {
      // Case C
      tone = math.min(97.0, baseColor.tone + 5.0);
      double chromaInterim = math.max(
        28.0,
        math.max(baseColor.chroma + 20.0, baseColor.chroma * 2.0),
      );
      if (colorRole == .surface) {
        chromaInterim = math.max(32.0, baseColor.chroma * 6.0);
      }
      chroma = math.min(chromaInterim, 66.0);
      if (isBaseline) {
        chroma = isDark ? 54.0 : 47.0;
      }
      final temp = Hct.from(endHue, chroma, tone);
      if (temp.chroma < chroma - _chromaEpsilon || lowChromaAccents) {
        tone = _findClosestTone(endHue, chroma, tone);
        if (colorRole != .surface) {
          tone = math.max(tone, baseColor.tone - (isDark ? 14.0 : 5.0));
        } else {
          tone = math.max(tone, baseColor.tone - (isDark ? 14.0 : 24.0));
        }
        if (isBaseline) {
          if (colorRole == .tertiary) {
            tone = isDark ? baseColor.tone - 7.0 : baseColor.tone - 10.0;
          } else if (colorRole != .surface) {
            tone = isDark ? baseColor.tone - 12.0 : baseColor.tone - 16.0;
          } else {
            tone = isDark ? baseColor.tone - 12.0 : baseColor.tone - 26.0;
          }
        }
      }
    }

    // Cyans-greens tone fix for light mode surface colors
    final isSurface = colorRole == .surface;
    if (!isDark && isSurface) {
      if (endHue >= 108.0 && endHue <= 137.0) {
        tone = math.min(tone, 94.0);
      } else if (endHue >= 138.0 && endHue <= 207.0) {
        tone = math.min(tone, 89.0);
      }
    }

    var endColor = Hct.from(endHue, chroma, tone);

    // Cyan colors require special handling
    if (endColor.hue >= 158.0 &&
        endColor.hue <= 207.0 &&
        endColor.chroma > 40.0) {
      endColor = Hct.from(endColor.hue, endColor.chroma * 0.9, endColor.tone);
    }

    // Yellow colors require special handling
    if (endColor.hue >= 105.0 && endColor.hue <= 139.0) {
      if (baseColor.tone <= 20.0 && baseColor.chroma > 8.0) {
        endColor = Hct.from(endColor.hue, endColor.chroma * 1.5, endColor.tone);
      } else if (endColor.tone >= 86.0) {
        endColor = Hct.from(endColor.hue, endColor.chroma * 1.2, endColor.tone);
      }
    }

    return endColor;
  }

  /// Generates the Energy Middle color given the base color, end color, and hue.
  static Hct _energyMiddleColor(
    Hct baseColor,
    Hct endColor,
    bool isDark,
    double middleHue,
    bool isBaseline,
  ) {
    final toneDiff = (endColor.tone - baseColor.tone).abs();
    var tone = 0.0;

    if (toneDiff > 20.0) {
      if (isBaseline) {
        tone = isDark
            ? baseColor.tone * 0.28 + endColor.tone * 0.72
            : baseColor.tone * 0.42 + endColor.tone * 0.58;
      } else {
        tone = (baseColor.tone * 2.0) / 3.0 + (endColor.tone * 1.0) / 3.0;
      }
    } else if (toneDiff < 8.0) {
      tone = (baseColor.tone * 1.0) / 3.0 + (endColor.tone * 2.0) / 3.0;
    } else {
      tone = (baseColor.tone * 1.0) / 2.0 + (endColor.tone * 1.0) / 2.0;
      if (isBaseline) {
        tone = baseColor.tone * 0.25 + endColor.tone * 0.75;
      }
    }

    double chroma = (baseColor.chroma + endColor.chroma) / 2.0;
    if (isBaseline) {
      chroma = math.max(baseColor.chroma, endColor.chroma);
    }
    return Hct.from(middleHue, chroma, tone);
  }

  static double _findClosestTone(
    double hue,
    double targetChroma,
    double baseTone,
  ) {
    var closestTone = -1.0;
    var minToneDiff = 1000.0;
    var maxChroma = -1.0;
    var toneWithMaxChroma = -1.0;

    for (var t = 0; t <= 100; t++) {
      final tDouble = t.toDouble();
      final testColor = Hct.from(hue, targetChroma, tDouble);
      // Track max chroma found
      if (testColor.chroma > maxChroma) {
        maxChroma = testColor.chroma;
        toneWithMaxChroma = tDouble;
      }

      if (testColor.chroma >= targetChroma - _chromaEpsilon) {
        final toneDiff = (t - baseTone).abs();
        if (toneDiff < minToneDiff) {
          closestTone = tDouble;
          minToneDiff = toneDiff;
        }
      }
    }

    // If no tone can reach the target chroma, return the tone with the max chroma
    if (closestTone < 0.0) return toneWithMaxChroma;

    return closestTone;
  }

  /// Checks if a color is considered "surface-like" by comparing it to the provided Surface color.
  ///
  /// <p>A color is surface-like if it is "closer" to the white/black pole than the Surface color,
  /// within a 2.5x factor in chroma and a 3.5x factor in tone.
  ///
  /// <p>Specifically:
  ///
  /// <ul>
  ///   <li>Its chroma must be less than 2.5x the Surface chroma.
  ///   <li>Its distance from the "pole" (0 for dark, 100 for light) must be less than 3.5x the
  ///       Surface's distance from the pole.
  /// </ul>
  ///
  /// @param baseColor The candidate color.
  /// @param surfaceColor The reference Surface color.
  /// @return True if the color is surface-like.
  static bool _isSurfaceLike(Hct baseColor, Hct surfaceColor) {
    final isDark = surfaceColor.tone <= 50.0;
    final baseChroma = baseColor.chroma;
    final baseTone = baseColor.tone;
    final surfaceChroma = surfaceColor.chroma;
    final surfaceTone = surfaceColor.tone;

    return baseChroma < 2.5 * surfaceChroma &&
        (isDark
            ? baseTone < 3.5 * math.max(2.0, surfaceTone)
            : 100.0 - baseTone < 3.5 * math.max(2.0, 100.0 - surfaceTone));
  }

  /// Checks if a color is considered "tertiary-like" relative to Primary and Tertiary colors.
  ///
  /// @param baseColor The candidate color.
  /// @param primaryColor The Primary color of the theme.
  /// @param tertiaryColor The Tertiary color of the theme.
  /// @return True if the color is closer to Tertiary than Primary within their range.
  static bool _isTertiaryLike(
    Hct baseColor,
    Hct primaryColor,
    Hct tertiaryColor,
  ) {
    final distPrimaryTertiary = MathUtils.differenceDegrees(
      primaryColor.hue,
      tertiaryColor.hue,
    );

    if (distPrimaryTertiary <= 10.0 * _getHueWeight(primaryColor.hue) ||
        distPrimaryTertiary <= 10.0 * _getHueWeight(tertiaryColor.hue)) {
      return false;
    }

    return MathUtils.differenceDegrees(baseColor.hue, tertiaryColor.hue) <
        15.0 * _getHueWeight(baseColor.hue);
  }

  static double _getHueWeight(double hue) {
    final h = MathUtils.sanitizeDegrees(hue);

    const anchors = <(double, double)>[
      (0.0, 1.0),
      (50.0, 1.0),
      (90.0, 0.6),
      (140.0, 0.9),
      (210.0, 1.2),
      (280.0, 1.5),
      (320.0, 1.1),
      (360.0, 1.0),
    ];

    for (var i = 0; i < anchors.length - 1; i++) {
      final h1 = anchors[i].$1;
      final w1 = anchors[i].$2;
      final h2 = anchors[i + 1].$1;
      final w2 = anchors[i + 1].$2;
      if (h >= h1 && h <= h2) {
        final t = (h - h1) / (h2 - h1);
        return w1 + t * (w2 - w1);
      }
    }
    return 1.0;
  }

  static double _getHueRotationMultiplier(double hue, bool isDark) {
    final h = MathUtils.sanitizeDegrees(hue);
    final n = switch (h) {
      <= 40.0 => 1.1,
      <= 60.0 => 1.2,
      <= 80.0 => 1.0,
      <= 90.0 => 0.85,
      <= 110.0 => 0.75,
      <= 120.0 => 0.9,
      <= 130.0 => 0.5,
      <= 160.0 => 0.7,
      <= 200.0 => 0.9,
      <= 280.0 => 1.0,
      <= 330.0 => 0.9,
      _ => 1.0,
    };
    return isDark ? n * 1.1 : n;
  }

  static double _adjustToneForChroma(
    double hue,
    double targetChroma,
    double originalTone,
    bool isDark,
    double minToneLight,
  ) {
    var bestTone = originalTone;
    var bestChroma = -1.0;

    if (!isDark) {
      final minTone = math.max(0.0, minToneLight);
      for (var t = 98.0; t >= minTone; t--) {
        final testHct = Hct.from(hue, targetChroma, t);
        if (testHct.chroma >= targetChroma - 0.5) {
          return t;
        }
        if (testHct.chroma > bestChroma) {
          bestChroma = testHct.chroma;
          bestTone = t;
        }
      }
    } else {
      bestChroma = Hct.from(hue, targetChroma, originalTone).chroma;
      if (bestChroma >= targetChroma - 0.5) {
        return originalTone;
      }

      for (var i = 1; i <= 5; i++) {
        final testTone = originalTone + i;
        if (testTone > 100.0) {
          break;
        }
        final testHct = Hct.from(hue, targetChroma, testTone);
        if (testHct.chroma > bestChroma) {
          bestChroma = testHct.chroma;
          bestTone = testTone;
        }
        if (testHct.chroma >= targetChroma - 0.5) {
          break;
        }
      }
    }
    return bestTone;
  }

  static List<Hct> _calculateEnergyColorsForComplement(
    Hct midHct,
    Hct endHct,
    bool isBaseline,
    bool isDark,
    Hct baseHct,
    double primaryHue,
    double tertiaryHue,
    bool lowChromaAccents,
  ) {
    final dir = MathUtils.rotationDirection(primaryHue, tertiaryHue);
    final baseTone = baseHct.tone;
    final baseHue = baseHct.hue;

    Hct compEndHct;
    double compEndHue;
    double compEndTone;
    if (isBaseline || lowChromaAccents) {
      compEndHue = MathUtils.sanitizeDegrees(
        endHct.hue + (isDark ? 12.0 : 17.0),
      );
      final compEndChroma = endHct.chroma + (isDark ? 8.0 : 12.0);
      compEndTone = endHct.tone + (isDark ? 5.0 : -10.0);
      compEndHct = Hct.from(
        compEndHue,
        MathUtils.clamp(compEndChroma, 0.0, 100.0),
        MathUtils.clamp(compEndTone, 0.0, 100.0),
      );
    } else {
      final hueMultiplier = _getHueRotationMultiplier(endHct.hue, isDark);
      compEndHue = MathUtils.sanitizeDegrees(
        endHct.hue + (24.0 * hueMultiplier * dir),
      );
      final compEndChroma = endHct.chroma + 8.0;
      compEndTone = _adjustToneForChroma(
        compEndHue,
        compEndChroma,
        endHct.tone,
        isDark,
        baseTone - 24.0,
      );
      compEndHct = Hct.from(
        compEndHue,
        MathUtils.clamp(compEndChroma, 0.0, 100.0),
        compEndTone,
      );
    }

    Hct compMidHct;
    if (isBaseline) {
      final compMidHue = MathUtils.sanitizeDegrees(
        midHct.hue + (isDark ? 10.0 : 19.0),
      );
      final compMidChroma = midHct.chroma + (isDark ? 4.0 : 12.0);
      final compMidTone = midHct.tone + (isDark ? 10.0 : -10.0);
      compMidHct = Hct.from(
        compMidHue,
        MathUtils.clamp(compMidChroma, 0.0, 100.0),
        MathUtils.clamp(compMidTone, 0.0, 100.0),
      );
    } else {
      double hueDifference;
      if (dir >= 0) {
        hueDifference = (compEndHue - baseHue + 360.0) % 360.0;
      } else {
        hueDifference = -((baseHue - compEndHue + 360.0) % 360.0);
      }
      final compMidHue = MathUtils.sanitizeDegrees(
        baseHue + (hueDifference * 3.0 / 4.0),
      );

      final targetMidChroma = midHct.chroma + 4.0;
      final compMidTone = (compEndTone * 3.0 / 5.0) + (baseTone * 2.0 / 5.0);
      compMidHct = Hct.from(
        compMidHue,
        MathUtils.clamp(targetMidChroma, 0.0, 100.0),
        MathUtils.clamp(compMidTone, 0.0, 100.0),
      );
    }
    return [compMidHct, compEndHct];
  }
}
