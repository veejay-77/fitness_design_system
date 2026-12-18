# Multi-Brand Fitness Design System (Flutter)

A white-label, token-driven mobile design system built in **Flutter** using `ThemeExtension`. One shared component library dynamically powers **three distinct fitness brand personalities**—updating colors, surface tones, corner radii, and Google Fonts typography in real time without changing widget code.

---

## Brand Themes

| Brand | Focus | Palette | Shape Language | Typography |
| :--- | :--- | :--- | :--- | :--- |
| **APEX** | Strength & HIIT | Dark `#0B0B0E` + Electric Lime `#D4FF00` | Sharp (`8px`) | Space Grotesk |
| **SOLACE** | Yoga & Recovery | Warm Cream `#FAF7F2` + Sage `#4A6B53` | Soft (`20px` / Pill buttons) | Plus Jakarta Sans |
| **STRIDE** | Running & Cardio | Crisp White `#FFFFFF` + Signal Orange `#FF4D2E` | Athletic (`14px` / `12px`) | Inter |

---

## Key Features

- **Token Architecture (`ThemeExtension`)**: Semantic color tokens (`bgCanvas`, `bgSurface`, `bgElevated`, `accent`, `onAccent`, `chartTrack`, `statusSuccess`), an 8pt spacing scale, and animated `lerp` transitions when switching brands.
- **Fitness-Ready Typography**: Uses `FontFeature.tabularFigures()` for live workout countdowns, BPM, and calorie counters so numbers stay aligned while ticking.
- **Tactile Feedback & Micro-Animations**: `AppButton` and `SetLoggerRow` include `HapticFeedback` and smooth press-scale / completion animations.
- **Interactive Gallery & Brand Compare**: Includes an in-app **Tokens Gallery** (`DsGalleryScreen`) and a **Side-by-Side Brand Comparison** screen (`BrandComparisonScreen`) rendering all three brands simultaneously.
- **Working App Prototype**:
  - **Today Dashboard**: Hero workout card, metric stat tiles, and 7-day activity chart.
  - **Explore Library**: Live search bar, category filter chips, and bookmarkable workout cards.
  - **Workout Detail**: Equipment tags, exercise breakdown, and sticky bottom CTA.
  - **Active Workout Player**: Live ticking `LiveTimerRing`, set logger rows, automatic `FloatingRestBar` (`+15s` / `Skip`), and completion bottom sheet.

---

## Project Structure

```text
lib/
├── design_system/
│   ├── tokens/
│   │   ├── app_tokens.dart             # ThemeExtension (colors & radii)
│   │   ├── app_spacing.dart            # 4pt / 8pt spacing scale
│   │   └── app_typography.dart         # Text styles + tabular-nums
│   ├── themes/
│   │   ├── apex_theme.dart
│   │   ├── solace_theme.dart
│   │   ├── stride_theme.dart
│   │   └── brand_type.dart
│   ├── components/
│   │   ├── core/                       # AppButton, AppCard, AppChip, AppTextField
│   │   └── fitness/                    # MetricStatTile, LiveTimerRing, WorkoutCard,
│   │                                   # SetLoggerRow, WeeklyStreakChart, FloatingRestBar
│   └── gallery/
│       ├── ds_gallery_screen.dart      # Live component playground
│       └── brand_comparison_screen.dart# Side-by-side 3-brand preview
├── features/
│   ├── home/today_screen.dart
│   ├── explore/explore_screen.dart
│   ├── workout_detail/workout_detail_screen.dart
│   ├── player/workout_player_screen.dart
│   └── shell/app_shell.dart
└── main.dart