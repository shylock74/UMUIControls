# UMUIControls — API Documentation

`UMUIControls` is a premium, lightweight, self-contained SwiftUI control library specifically tailored for macOS. It provides a comprehensive set of highly customizable, consistent, and accent-color-aware UI components designed for settings forms, inspector panels, and utility views.

All controls support consistent sizing modes (`.normal` and `.small`), and **default to `.small`** to suit standard dense Mac preference pages and sidebars.

---

## Directory Structure

To maintain a clean modular architecture, components are structured into dedicated subfolders under `Sources/UMUIControls/Controls/`:
- **`UMUITabBarUIView/`**: Tabs and horizontal navigation bar components.
- **`UMUIDisclosureGroup/`**: Flexible custom expandable disclosure cards and helpers.
- **`UMUIHSpacer/`**: Structured horizontal and vertical visual spacers.
- **`UMUILeftObjectView/`**: Layout and text baseline positioning modifiers.
- Custom controls (e.g., `UMUIBoxView.swift`, `UMUITappableSection.swift`, `UMUICenter.swift`, `UMUIZInset.swift`, `UMUIFrameExtensions.swift`) are organized as single, self-contained structural files.

---

## Table of Contents
1. [Core Features](#core-features)
2. [Component Index & Reference](#component-index--reference)
   - [UMUICapsuleButton](#1-umuicapsulebutton)
   - [UMUIMiniButton](#1b-umuiminibutton)
   - [UMUITextField](#2-umuitextfield)
   - [UMUICurrencyField](#2b-umuicurrencyfield)
   - [UMUIKnobControl](#3-umuiknobcontrol)
   - [UMUIColorPalettePicker](#4-umuicolorpalettepicker)
   - [UMUISlider](#5-umuislider)
   - [UMUIVerticalSlider](#6-umuiverticalslider)
   - [UMUISegmentedBar & UMUIMultiSegmentedBar](#7-umuisegmentedbar--umuimultisegmentedbar)
   - [UMUINumberControl](#8-umuinumbercontrol)
   - [UMUIAngleControl](#9-umuianglecontrol)
   - [UMUIPositionGrid](#10-umuipositiongrid)
   - [UMUIRadioButton](#11-umuiradiobutton)
   - [UMUIMiniSwitch & UMUISmallSwitch](#12-umuiminiswitch--umuismallswitch)
   - [UMUISection](#13-umuisection)
   - [UMUITagBar](#14-umuitagbar)
   - [UMUITagEditor](#15-umuitageditor)
   - [UMUICheckerboard](#16-umuicheckerboard)
   - [UMUITabBarUIView & UMUITabBarButton](#17-umtabbaruiview--umtabbarbutton)
   - [UMUIDisclosureGroup & Variants](#18-umdisclosuregroup--variants)
   - [UMUITappableSection](#19-umtappablesection)
   - [UMUIBoxView](#20-umboxview)
   - [UMUIHSpacer & UMUIVSpacer](#21-umhspacer--umvspacer)
   - [UMUICenter](#22-umcenter)
   - [UMUILeftObjectView & Alignment Modifiers](#23-umleftobjectview--alignment-modifiers)
   - [UMUIZInset](#24-umzinset)
   - [UMUIProgressView](#25-umuiprogressview)
   - [UMUIProgressBarView](#25a-umuiprogressbarview)
   - [UMUISettingsGlobalView & UMUISettingPaneView](#25b-umuisettingsglobalview--umuisettingpaneview)
   - [UMWidth, UMHeight & View Frame Extensions](#25c-umwidth-umheight--view-frame-extensions)
   - [UMUITextEditor](#25d-umuitexteditor)
   - [UMUICodeEditor](#25d2-umuicodeeditor)
   - [UMUIChatBubble](#25e-umuichatbubble)
   - [UMUIStatusPill](#25f-umuistatuspill)
   - [UMUIListRow](#25g-umuilistrow)
   - [UMUIKeyValueEditor](#25h-umuikeyvalueeditor)
   - [UMUIInspectorRow](#25i-umuiinspectorrow)
   - [UMUIThreeColumnSplitView](#25j-umuithreecolumnsplitview)
   - [UMUIStepBar](#25j2-umuistepbar)
   - [UMUIHexColorField & Hex Helpers](#25k-umuihexcolorfield--hex-helpers)
   - [UMUIEmptyStateView](#25l-umuiemptystateview)
   - [UMUIPopoverInfo](#25m-umuipopoverinfo)
   - [UMUICopyableURLText & UMUICopyableLink](#25n-umuicopyableurltext--umuicopyablelink)
   - [UMUILabeledRow](#25o-umuilabeledrow)
   - [UMUIColorWell](#25p-umuicolorwell)
   - [UMUINumberField](#25q-umuinumberfield)
   - [UMUIFontSelector & UMUIFontCatalog](#25r-umuifontselector--umuifontcatalog)
   - [UMUIToggleTextField](#25s-umuitoggletextfield)
   - [UMUISheetButton & UMUISheetContainer](#25t-umuisheetbutton--umuisheetcontainer)
   - [UMUIFileDropArea](#25u-umuifiledroparea)
   - [UMUIWindow](#25v-umuiwindow)
   - [Binding Helpers](#25w-binding-helpers)
   - [UMUILayoutConfig](#25x-umuilayoutconfig)
3. [Helper Extensions](#26-helper-extensions)
4. [Theming & Integration](#theming--integration)

---

## Core Features
- **macOS Oriented:** Designed strictly for macOS 11.0+ (`.macOS(.v11)`).
- **Accent-Color Aware:** Controls dynamically adapt to system or parent-level `.tint(_:)` / `.accentColor(_:)` styling without hardcoded values. Buttons also support dual-color gradients when a secondary color is defined via `.umSecondaryColor(_:)` or `.umAccentColor(_:secondary:)`.
- **Dynamic Color Contrast:** High-contrast text color selector calculated via W3C relative luminance.
- **Unified Sizing Sweep:** All controls support `.normal` and `.small` sizing modes, defaulting to `.small` for premium visual density.
- **Labels Never Truncate:** `labelWidth` is the minimum width of a leading label column (`umLabelColumn(_:)`). Rows sharing it stay aligned; a longer label widens its column instead of being cut to "Launc…".
- **Zero Third-Party Dependencies:** 100% native SwiftUI.

---

## Component Index & Reference

### 1. `UMUICapsuleButton`
A capsule-shaped button with a soft **tinted fill** (no border), text in the same color as the fill, and subtle hover/press states. `.gray` is neutral; `.accent` and `.custom(Color)` tint both fill and text. When a secondary color is defined via `.umSecondaryColor(_:)` or `.umAccentColor(_:secondary:)`, `.accent` buttons automatically render a vertical bicolored gradient with dynamically calculated high-contrast text.

#### Signatures & Initializers
```swift
// 1. Generic Content ViewBuilder
public init(
    style: UMUICapsuleButtonStyle = .gray,
    size: UMUICapsuleButtonSize = .small,
    action: @escaping () -> Void,
    @ViewBuilder label: () -> Label
)

// 2. Convenience Text Title
public init(
    _ title: String,
    style: UMUICapsuleButtonStyle = .gray,
    size: UMUICapsuleButtonSize = .small,
    action: @escaping () -> Void
) where Label == Text

// 3. Convenience Icon & Text
public init(
    _ title: String,
    systemImage: String,
    style: UMUICapsuleButtonStyle = .gray,
    size: UMUICapsuleButtonSize = .small,
    action: @escaping () -> Void
) where Label == SwiftUI.Label<Text, Image>
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `style` | `UMUICapsuleButtonStyle` | `.gray` | The color theme: `.gray`, `.accent`, `.custom(Color)`, or `.prominent`. |
| `size` | `UMUICapsuleButtonSize` | `.small` | The sizing configuration: `.large`, `.normal`, or `.small`. |
| `action` | `() -> Void` | *Required* | Closure invoked when the button is clicked. |
| `label` | `View` | *Required* | SwiftUI content layout wrapped inside the capsule. |

> [!IMPORTANT]
> **Memory Safety:** If the `action` closure captures reference types (like view controllers or view models), ensure you capture them weakly (e.g. `[weak self]`) to prevent strong reference cycles and memory leaks.

#### Color & Sizing Enums
```swift
public enum UMUICapsuleButtonStyle: Sendable, Equatable {
    case gray                // Gray bg; black/white text depending on contrast
    case accent              // System accent bg; black/white text depending on contrast
    case custom(Color)       // Custom color bg; black/white text calculated dynamically
    case prominent           // Opaque accent bg, white text (contrast >= 4.5:1), for the main action
}

public enum UMUICapsuleButtonSize: Sendable, Equatable {
    case large               // .title font, 24px horizontal / 12px vertical padding
    case normal              // .body font, 16px horizontal / 8px vertical padding
    case small               // .caption font, 12px horizontal / 6px vertical padding
}
```

#### Interactive Behavior
- **Hover:** Scales to `1.02`, brightens by `+0.04`, and adds a soft shadow.
- **Press:** Compresses to `0.96` and dims by `-0.08` for mechanical feedback.

---

### 1b. `UMUIMiniButton`
A compact capsule soft-pill button (tinted fill, borderless) designed to be used in place of `UMBorderlessSmallButton` or whenever space is very limited and the UI needs to be kept extremely compact yet clear and readable.

#### Signatures & Initializers
```swift
// 1. Generic Content ViewBuilder
public init(
    style: UMUIMiniButtonStyle = .gray,
    action: @escaping () -> Void,
    @ViewBuilder label: () -> Label
)

// 2. Convenience Text Title
public init(
    _ title: String,
    style: UMUIMiniButtonStyle = .gray,
    action: @escaping () -> Void
) where Label == Text

// 3. Convenience Icon & Text (spaced at 5pt)
public init(
    _ title: String,
    systemImage: String,
    style: UMUIMiniButtonStyle = .gray,
    action: @escaping () -> Void
) where Label == HStack<TupleView<(Image, Text)>>
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `style` | `UMUIMiniButtonStyle` | `.gray` | The soft-pill color theme: `.gray`, `.accent`, or `.custom(Color)`. |
| `action` | `() -> Void` | *Required* | Closure invoked when the button is clicked. |
| `label` | `View` | *Required* | SwiftUI content layout wrapped inside the soft-pill capsule. |

#### Color Enum
```swift
public enum UMUIMiniButtonStyle: Sendable, Equatable {
    case gray                // Neutral gray soft-pill
    case accent              // System accent soft-pill
    case custom(Color)       // Custom color soft-pill
}
```

#### Design & Interactive Behavior
- **Typography:** Fixed `11pt` size with medium weight (`.medium`) for high legibility on dark and light backgrounds.
- **Border:** Subtle hairline outline with a non-intrusive `0.75pt` stroke width.
- **Padding:** Comfortable `8pt` horizontal and `3pt` vertical padding with `5pt` spacing between icon and text.
- **Background:** Soft translucent fill (e.g. `8%` resting opacity) with responsive tactile brightening on hover (`14%`) and press (`20%`).
- **Disabled State:** Opacity is automatically reduced to `40%`.

---

### 2. `UMUITextField`
A text entry control featuring an optional leading label, custom rounded-rect styling with focus ring glow, secure entry support, and a non-blocking 0.3s background-threaded debounced binding. 

*Fully backward-compatible with macOS 11 (uses legacy bindings when `@FocusState` is unavailable).*

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    placeholder: String = "",
    value: Binding<String>,
    size: UMUITextFieldSize = .small,
    isSecure: Bool = false,
    isClearable: Bool = false,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional label displayed horizontally on the left of the input. |
| `placeholder` | `String` | `""` | Helper placeholder string. |
| `value` | `Binding<String>` | *Required* | Parent binding updated via debounce/commit. |
| `size` | `UMUITextFieldSize` | `.small` | Size configuration: `.normal` or `.small` (caption-sized). |
| `isSecure` | `Bool` | `false` | Enables password hide/reveal mode (bullets vs characters). |
| `isClearable` | `Bool` | `false` | Shows a trailing clear button while the field has text. |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |

#### Timing & Focus Logic
- **0.3s Debounce:** Local keystrokes update local state instantly for latency-free typing. Synchronization to `value` is debounced by `300ms` completely in a background queue (`DispatchQueue.global(qos: .userInteractive)`), leaving the MainActor entirely unencumbered.
- **Instant Sync:** Synchronizes immediately (bypassing debounce) on **Enter/Return**, **blur (losing focus)**, or **disappear (`onDisappear`)**.
- **Eye Toggle:** Retains keyboard focus on the field programmatically so typing is never interrupted when toggling password visibility.
- **Clear Button:** Appears only while the field has text, empties it, and syncs `value` immediately without waiting for the debounce. Focus stays on the field, so you can keep typing.

---

### 2b. `UMUICurrencyField`
A currency amount field with an optional leading label, a fixed trailing currency symbol, and the same rounded-rect look and focus glow as `UMUITextField`. Unlike `TextField(value:formatter:)`, it never writes the binding while you type: the parent does not re-render on every keystroke, so the field keeps focus.

*Fully backward-compatible with macOS 11 (uses legacy bindings when `@FocusState` is unavailable).*

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    value: Binding<Double>,
    currency: String = "€",
    decimals: Int = 2,
    size: UMUICurrencyFieldSize = .small,
    labelWidth: CGFloat = 80,
    fieldWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional label displayed horizontally on the left of the field. |
| `value` | `Binding<Double>` | *Required* | Amount, written only on commit and rounded to `decimals` places. |
| `currency` | `String` | `"€"` | Symbol shown after the amount, outside the editable text. An empty string hides it. |
| `decimals` | `Int` | `2` | Fraction digits shown in the field and kept on commit. |
| `size` | `UMUICurrencyFieldSize` | `.small` | Size configuration: `.normal` or `.small` (caption-sized). |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |
| `fieldWidth` | `CGFloat` | `80` | Width of the bordered field, currency symbol included. |

#### Commit Logic
- **Commit Only:** Keystrokes edit a local copy of the text. `value` is written on **Enter/Return**, **blur (losing focus)**, or **disappear (`onDisappear`)**, and only if the text was actually changed.
- **Esc Reverts:** The system Cancel command (`onExitCommand`, Esc) discards the edit in progress and restores the last committed amount without touching `value`.
- **Invalid Input:** Empty or unparsable text reverts to the last committed amount.
- **Locale-Tolerant Parsing:** Accepts both `,` and `.` as decimal separator (`7,49`, `7.49`, `1.234,56`, `1,234.56`); spaces and the currency symbol are ignored. The committed amount is reformatted with the current locale.
- **Outside Changes Win:** If `value` changes from outside while editing (e.g. another record gets selected), the field shows the new amount and drops the half-typed text, so it is never committed into the wrong record.

#### Usage Example
```swift
@State private var fullPrice = 14.99
UMUICurrencyField(label: "Full Price:", value: $fullPrice, size: .normal, labelWidth: 72, fieldWidth: 72)
```

---

### 3. `UMUIKnobControl`
A professional-grade visual rotary dial knob optimized for creative, parameter-dense inspectors (like audio volume/panning VST layouts).

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    value: Binding<Double>,
    range: ClosedRange<Double> = 0...1,
    defaultValue: Double? = nil,
    size: UMUIKnobControlSize = .small,
    customDiameter: CGFloat? = nil,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional leading label text. |
| `value` | `Binding<Double>` | *Required* | Bound double value adjusted by the knob. |
| `range` | `ClosedRange<Double>`| `0...1` | Active clamped bounds for values. |
| `defaultValue`| `Double?` | `nil` | Optional default value reset on double-click. |
| `size` | `UMUIKnobControlSize` | `.small` | Sizing configuration: `.normal` (40pt diameter) or `.small` (26pt diameter). |
| `customDiameter`| `CGFloat?` | `nil` | Optional custom diameter override in points. |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |

#### Premium Features
- **Vertical Drag Gestures:** Dragging vertically up increases value, dragging down decreases it. Bypasses standard circular tracking to guarantee industry-grade control precision.
- **Double-Click Reset:** Double-clicking the knob triggers a quick spring transition back to its `defaultValue`.
- **Value Tooltip:** Hovering or dragging triggers a dynamic tooltip popup centered over the dial, revealing the decimal value in real-time.

---

### 4. `UMUIColorPalettePicker`
A compact color selection strip combining preconfigured swatches with a system-wide magnifying glass eyedropper tool.

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    selection: Binding<Color>,
    palette: [Color] = defaultPalette,
    size: UMUIColorPalettePickerSize = .small,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional leading label. |
| `selection` | `Binding<Color>` | *Required* | Bound selected Color. |
| `palette` | `[Color]` | `defaultPalette`| Preset swatches (HSL-harmonized list). |
| `size` | `UMUIColorPalettePickerSize`| `.small` | Sizing configuration: `.normal` or `.small`. |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |

#### Thread Safety & Custom Colors
- **Thread Safety:** Integrates macOS native `NSColorSampler` for system color picking. The system callback executes on a background thread; the control explicitly dispatches back to `DispatchQueue.main` for binding writes to prevent background thread warnings.
- **Dynamic Swatch Addition:** If the eyedropper selects a custom color not in the `palette`, it generates a temporary selected "+ Custom" swatch in the flow list so the custom color is instantly visible and editable.

---

### 5. `UMUISlider`
A custom premium horizontal slider matching Apple's macOS Control Center styling. Features a glassmorphic bar, dynamic accent fill, and a zoom thumb handle that displays only on interaction.

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    value: Binding<Double>,
    range: ClosedRange<Double> = 0...1,
    size: UMUISliderSize = .small,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional leading label. |
| `value` | `Binding<Double>` | *Required* | Bound numeric value. |
| `range` | `ClosedRange<Double>`| `0...1` | Dynamic limits for the fader. |
| `size` | `UMUISliderSize` | `.small` | Sizing configuration: `.normal` (12pt track, 16pt thumb) or `.small` (8pt track, 12pt thumb). |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |

#### Micro-Interactions
- **Zero-Distance Click-to-Snap:** Clicking anywhere along the path immediately snaps the slider value to that horizontal coordinate.
- **Interactive Thumb Reveal:** The white circular grab thumb remains hidden inside the bar to avoid visual clutter and scales up to full size (`1.0`) only when the mouse hovers or drags.

---

### 6. `UMUIVerticalSlider`
A high-fidelity vertical fader control with side tick-marks, a mixing desk horizontal pill fader knob, and coordinate reversing modes.

#### Signature & Initializer
```swift
public init(
    label: String? = nil,
    value: Binding<Double>,
    range: ClosedRange<Double> = 0...1,
    height: CGFloat? = nil,
    size: UMUIVerticalSliderSize = .small,
    inverted: Bool = false,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional leading label text. |
| `value` | `Binding<Double>` | *Required* | Bound double value. |
| `range` | `ClosedRange<Double>`| `0...1` | Clamped range bounds. |
| `height` | `CGFloat?` | `nil` | Dynamic vertical height. Defaults to 150px in `.normal` and 110px in `.small`. |
| `size` | `UMUIVerticalSliderSize`| `.small` | Sizing configuration: `.normal` or `.small`. |
| `inverted` | `Bool` | `false` | If true, max value is at the bottom (increases downward). |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |

#### Graduation & Thumb Style
- **Graduation Ticks:** Draws a structural ticks panel with precise step markers at `0%`, `25%`, `50%`, `75%`, and `100%`.
- **Fader Grip:** Emulates professional recording studio mixing faders using a wide rectangular grip handle featuring central horizontal guide lines.

---

### 7. `UMUISegmentedBar` & `UMUIMultiSegmentedBar`
Visual segmented selection bars. Supports single-selection with a magnetic sliding pill backdrop, and multi-selection with individual glowing status slots.

#### Signatures
```swift
// 1. Single Selection
public init(
    label: String? = nil,
    options: [String],
    selection: Binding<String>,
    size: UMUISegmentedBarSize = .small,
    labelWidth: CGFloat = 80,
    mode: UMUISegmentedBarMode = .auto,
    iconProvider: ((String) -> String?)? = nil,
    horizontalPadding: CGFloat? = nil,
    titleOnlySelected: Bool = false     // only the selected segment shows its title
)

// 2. Multi Selection
public init(
    label: String? = nil,
    options: [String],
    selection: Binding<Set<String>>,
    size: UMUISegmentedBarSize = .small,
    labelWidth: CGFloat = 80
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `label` | `String?` | `nil` | Optional leading label. |
| `options` | `[String]` | *Required* | Set of text string items. |
| `selection` | `Binding` | *Required* | Bound selection (a `String` or a `Set<String>`). |
| `size` | `UMUISegmentedBarSize`| `.small` | Sizing configuration: `.normal` or `.small`. |
| `labelWidth` | `CGFloat` | `80` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |
| `titleOnlySelected` | `Bool` | `false` | Single selection with `iconProvider`: the other segments show only their icon, with the title in the tooltip. For many options in a toolbar. |

#### Gliding Mechanisms
- **Gliding Pill (Single-Selection):** Employs SwiftUI's `@Namespace` and hardware-accelerated `matchedGeometryEffect` to perform buttery-smooth gliding animations from one segment to the next.
- **Individual Glow (Multi-Selection):** Toggles individual options instantly, and active items glow in the accent color, matching the look of side-panel state toggles.

---

### 8. `UMUINumberControl`
A compact horizontal slider/field combo for fine-tuning double values.

#### Signature
```swift
public init(
    title: String,
    value: Binding<Double>,
    range: ClosedRange<Double>,
    isPercentage: Bool = false,
    unit: String? = nil,
    decimals: Int = 0,
    size: UMUINumberControlSize = .small,
    allowsOutOfRangeInput: Bool = false,
    labelWidth: CGFloat = 50,
    fieldWidth: CGFloat = 60
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `title` | `String` | *Required* | Leading label. |
| `value` | `Binding<Double>` | *Required* | Numeric binding value. |
| `range` | `ClosedRange<Double>`| *Required* | Clamped bounds for slider. |
| `allowsOutOfRangeInput` | `Bool` | `false` | When `true`, a typed value is not clamped to `range` (only the slider is). The field also writes only when the typed number differs from the current value, so focusing and leaving a field never rewrites it. |
| `isPercentage`| `Bool` | `false` | If true, multiplies display value by 100 and sets unit to `%`. |
| `unit` | `String?` | `nil` | Appended text unit (e.g. "px", "s"). |
| `decimals` | `Int` | `0` | Fraction precision of text box. |
| `size` | `UMUINumberControlSize`| `.small` | Sizing configuration: `.normal` or `.small`. |
| `labelWidth` | `CGFloat` | `50` | Minimum width of the leading label column. A longer label widens it instead of being truncated. |
| `fieldWidth` | `CGFloat` | `60` | Horizontal space reserved for input. |

---

### 9. `UMUIAngleControl`
A rotary dial knob designed to edit angles visually.

#### Signature
```swift
public init(
    angle: Binding<Double>,
    size: UMUIAngleControlSize = .small,
    customDiameter: CGFloat? = nil
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `angle` | `Binding<Double>` | *Required* | Angle value in degrees, clamped between `-180` and `180`. |
| `size` | `UMUIAngleControlSize` | `.small` | Sizing configuration: `.normal` (80pt diameter) or `.small` (50pt diameter). |
| `customDiameter`| `CGFloat?` | `nil` | Optional custom diameter override in points. |

#### Snapping Modifier
- Pressing `Command (⌘)` while rotating snaps the value to local `15°` increments.

---

### 10. `UMUIPositionGrid`
A 3×3 anchor selection panel mapping coordinates visually.

#### Signature
```swift
public init(
    selection: Binding<UMUIPosition>,
    size: UMUIPositionGridSize = .small,
    action: (() -> Void)? = nil
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `selection` | `Binding<UMUIPosition>`| *Required* | Bound coordinate state. |
| `size` | `UMUIPositionGridSize` | `.small` | Sizing configuration: `.normal` (26pt buttons) or `.small` (20pt buttons). |
| `action` | `(() -> Void)?` | `nil` | Callback executed after selected coordinate changes. |

> [!IMPORTANT]
> **Memory Safety:** If the `action` closure captures reference types (like view controllers or view models), ensure you capture them weakly (e.g. `[weak self]`) to prevent strong reference cycles and memory leaks.

#### UMUIPosition Enum Cases
`topLeft`, `top`, `topRight`, `left`, `center`, `right`, `bottomLeft`, `bottom`, `bottomRight`.

---

### 11. `UMUIRadioButton`
A minimalist circular radio button using SF Symbols.

#### Signature
```swift
public init(
    selected: Bool,
    size: UMUIRadioButtonSize = .small,
    action: @escaping () -> Void
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `selected` | `Bool` | *Required* | Filled/Selected visual state indicator. |
| `size` | `UMUIRadioButtonSize`| `.small` | Sizing configuration: `.normal` (body font size) or `.small` (caption font size). |
| `action` | `() -> Void` | *Required* | Click action. |

> [!IMPORTANT]
> **Memory Safety:** If the `action` closure captures reference types (like view controllers or view models), ensure you capture them weakly (e.g. `[weak self]`) to prevent strong reference cycles and memory leaks.

---

### 12. `UMUIMiniSwitch` & `UMUISmallSwitch`
Sized wrappers for standard SwiftUI toggle switches, optimized for dense sidebar layouts.

#### Signatures
```swift
// UMUIMiniSwitch (extremely compact layout)
public init(
    _ title: String, 
    isOn: Binding<Bool>, 
    size: UMUISwitchSize = .small
)

// UMUISmallSwitch (standard sidebar layout)
public init(
    _ title: String, 
    isOn: Binding<Bool>, 
    size: UMUISwitchSize = .small
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `title` | `String` | *Required* | Text tag adjacent to the toggle. |
| `isOn` | `Binding<Bool>`| *Required* | Target boolean state. |
| `size` | `UMUISwitchSize` | `.small` | Sizing configuration: `.normal` or `.small`. |

---

### 13. `UMUISection`
A grouped container holding child components inside a consistent subtle border.

#### Signature
```swift
public init(
    _ title: String? = nil,
    size: UMUISectionSize = .small,
    @ViewBuilder content: () -> Content
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `title` | `String?` | `nil` | Optional header title rendered in small bold text. |
| `size` | `UMUISectionSize` | `.small` | Sizing configuration: `.normal` or `.small`. |
| `content` | `() -> Content` | *Required* | SwiftUI components grouped inside the card. |

---

### 14. `UMUITagBar`
A horizontal scrolling strip displaying selectable tags.

#### Signature
```swift
public init(
    tags: [String],
    selectedTags: Binding<Set<String>>,
    size: UMUITagBarSize = .small
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `tags` | `[String]` | *Required* | Array of tags. |
| `selectedTags`| `Binding<Set<String>>`| *Required* | Currently active tags. Selection toggles membership. |
| `size` | `UMUITagBarSize` | `.small` | Sizing configuration: `.normal` or `.small`. |

---

### 15. `UMUITagEditor`
An editable flow panel supporting addition, removal, and suggested popular tags.

#### Signature
```swift
public init(
    tags: Binding<[String]>,
    availableTags: [String] = [],
    size: UMUITagEditorSize = .small
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `tags` | `Binding<[String]>` | *Required* | Array of applied active tags. |
| `availableTags`| `[String]` | `[]` | Suggested popular tags in popover editor. |
| `size` | `UMUITagEditorSize`| `.small` | Sizing configuration: `.normal` or `.small`. |

---

### 16. `UMUICheckerboard`
A lightweight, high-performance checkerboard pattern to overlay transparency in images or assets.

#### Signature
```swift
public init(
    size: UMUICheckerboardSize = .small,
    squareSize: CGFloat? = nil,
    color1: Color = .white,
    color2: Color = Color.gray.opacity(0.3)
)
```

#### Parameters
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `size` | `UMUICheckerboardSize`| `.small` | Sizing configuration: `.normal` or `.small`. |
| `squareSize` | `CGFloat?` | `nil` | Optional custom square size override (overrides sizing mode). |
| `color1` | `Color` | `.white` | Color of primary checker tiles. |
| `color2` | `Color` | `.gray.opacity(0.3)` | Color of secondary checker tiles. |

---

### 17. `UMUITabBarUIView` & `UMUITabBarButton`
A segmented horizontal tab bar controller with responsive bounding background highlights and custom rounded corner layouts.

#### Initializer
```swift
public init(
    labelAndIds: [LabelAndId],
    selectedId: Binding<String>,
    selectedColor: Color = .mildDarkGray
)
```

#### `LabelAndId` Structure
```swift
public struct LabelAndId: Identifiable, Equatable {
    public var id: String
    public var label: String
    public var icon: String?
}
```

---

### 18. `UMUIDisclosureGroup` & Variants
A rich set of expandable disclosure card containers styled with clean bounding containers. Available in five configurations:
- **`UMUIDisclosureGroup`**: Standard expandable toggle group card.
- **`UMUIExpansionDisclosureGroup`**: An interactive text field header with expandable content.
- **`UMUISwitchExpansionDisclosureGroup`**: Expandable layout tied directly to a compact switch control.
- **`UMUIExpansionDisclosureSGroup`**: Expandable card with minimal visual noise.
- **`UMUIGeneralDisclosureGroup`**: Expandable group using a fully customized header ViewBuilder.

**Usage Example:**
```swift
@State private var isExpanded = false
UMUIDisclosureGroup("Advanced Tuning", expanded: $isExpanded) {
    Text("Configure fine variables here...")
}
```

---

### 19. `UMUITappableSection`
A beautiful expandable card section container that expands/collapses when tapping anywhere on the title segment. Leverages `UMUISection` under the hood.

#### Signature
```swift
public init(
    _ title: String,
    open: Binding<Bool>,
    @ViewBuilder content: @escaping () -> Content
)
```

---

### 20. `UMUIBoxView`
A visual decorative layout grouping container drawing a continuous rounded stroke border and dynamic background overlay.

#### Signature
```swift
public init(
    cornerRadius: CGFloat = 10,
    borderWidth: CGFloat = 2,
    backColor: Color? = nil,
    foreColor: Color
)
```

---

### 21. `UMUIHSpacer` & `UMUIVSpacer`
Clean, native horizontal and vertical spacing layout boxes drawing empty spacing areas.
- **`UMUIHSpacer(20)`**: Adds a horizontal transparent gap.
- **`UMUIVSpacer(10)`**: Adds a vertical transparent gap.

---

### 22. `UMUICenter`
A layout ViewModifier utility that centers any target view horizontally, vertically, or in both directions.

#### Extension Method
`someView.umCenter(_ direction: UMUICenter.Direction)`

---

### 23. `UMUILeftObjectView` & Alignment Modifiers
A rich collection of layout positioning ViewModifiers that position elements within dynamic frames:
- **`.umLeft(width: CGFloat?)`**: Left-aligns a view (optionally restricting its width).
- **`.umRight(width: CGFloat?)`**: Right-aligns a view (optionally restricting its width).
- **`.umCentered()` / `.umHCentered()`**: Centers a view horizontally.
- **`.umZCentered()` / `.umVCentered()`**: Centers a view vertically.

---

### 24. `UMUIZInset`
A bounding layout modifier that positions inner content toward a specific corner or edge inside structural grid blocks.

#### Extension Method
`someView.umZInset(_ corner: UMUIZInset.Corner)`

---

### 25. `UMUIProgressView`
A custom indeterminate progress indicator featuring concentric animated wheels. It contains strictly graphical components and no text elements, adapting dynamically to the parent frame and sizes.

#### Signatures & Initializers
```swift
// 1. Progress View Initializer
public init(style: UMUIProgressViewStyle = UMUIProgressViewStyle())

// 2. Style Initializer
public init(tintColor: Color? = nil)
```

#### Parameters
##### `UMUIProgressView`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `style` | `UMUIProgressViewStyle` | `UMUIProgressViewStyle()` | The style configuration containing color preferences. |

##### `UMUIProgressViewStyle`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `tintColor` | `Color?` | `nil` | The primary color of the progress indicator wheels. Defaults to gray if nil, falling back to accent color. |

#### Design & Interactive Behavior
- **Concentric Motion:** Features two rings rotating in opposite directions. The outer wheel rotates clockwise, and the inner wheel rotates counterclockwise at a different speed (`1.5x` speed).
- **Responsive Scaling:** Dynamically adjusts the outer and inner stroke widths based on the allocated frame size (e.g. thinner strokes if size <= 24pt, thicker strokes if size > 24pt).
- **Animation:** Runs a continuous, linear rotation driven by Core Animation, outside the app's main thread: a spinner on screen costs no CPU and triggers no SwiftUI updates. Being an `NSView` underneath, it is not drawn by `ImageRenderer`.

#### Usage Examples
```swift
// Basic progress view with default style (gray color)
UMUIProgressView()
    .frame(width: 40, height: 40)

// Progress view with a custom accent/tint color and compact size
UMUIProgressView(style: UMUIProgressViewStyle(tintColor: .orange))
    .frame(width: 20, height: 20)
```

---

### 25a. `UMUIProgressBarView`
A horizontal, deterministic progress bar featuring a sleek 4px height, rounded corner radii (`2px`), and an optional jitter-free percentage indicator on the right.

#### Signatures & Initializers
```swift
// 1. Primary Initializer
public init(
    value: Double,
    showPercentage: Bool = true,
    showDecimals: Bool = false,
    style: UMUIProgressBarViewStyle = UMUIProgressBarViewStyle()
)

// 2. Convenience Initializer with direct tintColor
public init(
    value: Double,
    showPercentage: Bool = true,
    showDecimals: Bool = false,
    tintColor: Color? = nil
)

// 3. Style Initializer
public init(tintColor: Color? = nil)
```

#### Parameters
##### `UMUIProgressBarView`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `value` | `Double` | *Required* | Normalized progress value ranging from `0.0` to `1.0`. Automatically clamped. |
| `showPercentage` | `Bool` | `true` | Controls whether the percentage text indicator is displayed to the right of the bar. |
| `showDecimals` | `Bool` | `false` | When `true`, displays 1 decimal place (e.g., `75.5%`). When `false`, displays integer percentage (e.g., `75%`). |
| `style` | `UMUIProgressBarViewStyle` | `UMUIProgressBarViewStyle()` | Visual style configuration for the progress bar. |
| `tintColor` | `Color?` | `nil` | Optional custom fill color for convenience initialization. Defaults to `.accentColor` if nil. |

##### `UMUIProgressBarViewStyle`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `tintColor` | `Color?` | `nil` | The primary fill color of the progress bar track. |

#### Design & Interactive Behavior
- **Sleek 4px Height:** Designed with a 4.0pt height and 2.0pt corner radius (`Capsule`/`RoundedRectangle`).
- **Jitter-Free Indicator:** Percentage labels use monospaced digit formatting with a fixed layout frame width (`38pt` for integer, `48pt` for decimals) to prevent horizontal layout shift or flickering during updates.
- **Normalized Value:** Accepts values from `0.0` (0%) to `1.0` (100%).

#### Usage Examples
```swift
// Standard progress bar with default percentage label (e.g. 75%)
UMUIProgressBarView(value: 0.75)

// Progress bar displaying 1 decimal place (e.g. 75.5%)
UMUIProgressBarView(value: 0.755, showPercentage: true, showDecimals: true)

// Progress bar with custom tint color and no percentage text
UMUIProgressBarView(value: 0.40, showPercentage: false, tintColor: .orange)
```

---

### 25b. `UMUISettingsGlobalView` & `UMUISettingPaneView`
A comprehensive, premium macOS-styled settings panel component featuring a left navigation sidebar with custom SF Symbols and text labels, and a right content container card with dynamic headers.

#### Signatures & Initializers

##### `UMUISettingPaneView`
```swift
public init<Content: View>(
    id: String? = nil,
    icon: String,
    name: String,
    @ViewBuilder content: () -> Content
)
```

##### `UMUISettingsGlobalView`
```swift
// 1. Automatic Key-Based Persistence Initializer
public init(
    storageKey: String = "UMUIControls.Settings.selectedPane",
    accentColor: Color? = nil,
    @UMUISettingPaneViewBuilder panes: () -> [UMUISettingPaneView]
)

// 2. External State Binding Initializer
public init(
    selectedPane: Binding<String>,
    accentColor: Color? = nil,
    @UMUISettingPaneViewBuilder panes: () -> [UMUISettingPaneView]
)
```

#### Parameters

##### `UMUISettingPaneView`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `id` | `String?` | `nil` | Optional unique identifier. Defaults to the pane name if not provided. |
| `icon` | `String` | *Required* | The SF Symbol name to represent this pane in the navigation sidebar. |
| `name` | `String` | *Required* | The display name of the settings pane in the sidebar and header. |
| `content` | `() -> Content` | *Required* | A `@ViewBuilder` closure returning the content view. |

##### `UMUISettingsGlobalView`
| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `storageKey` | `String` | `"UMUIControls.Settings.selectedPane"` | The key string to automatically persist the selected pane index inside `UserDefaults`. |
| `selectedPane` | `Binding<String>` | *Required* | An external binding to control the selected pane programmatically or bind to standard state. |
| `accentColor` | `Color?` | `nil` | Optional accent color override (defaults to the environment or system accent color). |
| `panes` | `() -> [UMUISettingPaneView]` | *Required* | A `@ViewBuilder` result builder gathering settings pane views. |

#### Design & Interactive Behavior
- **Dual-Pane Layout:** Designed as a split-pane interface with a left sidebar (180px fixed width) containing scrollable item categories and a main settings frame on the right.
- **Selection Visuals:** The active category button is highlighted in the accent color (or custom `accentColor`). The text and icon automatically calculate contrast: for light backgrounds (like yellow), they adapt to `.darkGray` with a matching subtle container box, ensuring optimal legibility.
- **State Persistence:** Automatically remembers and retrieves the last open pane across app launches, using either the default/custom `storageKey` key under the hood or an external binding.
- **Backwards Compatibility:** Includes a typealias alias `UMUISettingsGloablView` to support accidental typos.

#### Usage Examples

##### 1. Managed Persistence (Simplest)
```swift
struct MySettingsView: View {
    var body: some View {
        UMUISettingsGlobalView(storageKey: "app.settings.selected_pane") {
            UMUISettingPaneView(icon: "gearshape", name: "General") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("General Configurations")
                    Divider()
                    // add other UMUIControls components...
                }
            }
            UMUISettingPaneView(icon: "bell", name: "Notifications") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Notification Settings")
                    Divider()
                }
            }
        }
        .frame(width: 600, height: 400)
    }
}
```

##### 2. External Binding Control
```swift
struct CustomParentView: View {
    @State private var activePane = "General"
    
    var body: some View {
        UMUISettingsGlobalView(selectedPane: $activePane) {
            UMUISettingPaneView(id: "General", icon: "gearshape", name: "General Settings") {
                Text("General Settings Panel")
            }
            UMUISettingPaneView(id: "Advanced", icon: "slider.horizontal.3", name: "Advanced Tuning") {
                Text("Advanced Parameter Settings")
            }
        }
    }
}
```

---

### 25c. `UMWidth`, `UMHeight` & View Frame Extensions
Convenience view modifiers and extensions providing expressive syntax for setting fixed, minimum, maximum, rectangle, and square sizing on SwiftUI views.

#### Modifiers & Extensions

##### `UMWidth` & `UMHeight` Modifiers
- **`UMWidth(width: CGFloat)`**: Applies a fixed frame width with non-negative validation (`max(width, 0)`).
- **`UMHeight(height: CGFloat)`**: Applies a fixed frame height with non-negative validation (`max(height, 0)`).

##### `.umWidth()` Extensions
```swift
func umWidth(_ w: CGFloat?) -> some View
func umWidth(min width: CGFloat) -> some View
func umWidth(max width: CGFloat) -> some View
```

##### `.umHeight()` Extensions
```swift
func umHeight(_ height: CGFloat?) -> some View
func umHeight(min height: CGFloat) -> some View
func umHeight(max height: CGFloat) -> some View
func umHeight(min: CGFloat, max: CGFloat) -> some View
```

##### `.umRect()` & `.umSide()` Extensions
```swift
func umRect(_ w: CGFloat, _ h: CGFloat) -> some View
func umRect(_ w: CGFloat, min h: CGFloat) -> some View
func umRect(_ w: CGFloat, max h: CGFloat) -> some View
func umRect(min width: CGFloat, _ height: CGFloat) -> some View
func umRect(min width: CGFloat, min height: CGFloat) -> some View
func umRect(size: CGSize?) -> some View
func umSide(_ s: CGFloat) -> some View
```

##### `.umDark()` & `.umDarkRect()` Extensions
```swift
func umDark() -> some View
func umDarkRect(_ w: CGFloat, _ h: CGFloat? = nil) -> some View
func umDarkRect(minWidth w: CGFloat, _ h: CGFloat? = nil) -> some View
func umDarkRect(_ w: CGFloat? = nil, minHeight h: CGFloat) -> some View
func umDarkRect(minWidth w: CGFloat, minHeight h: CGFloat) -> some View
```

#### Usage Example
```swift
// Fixed width and height
Text("Hello")
    .umWidth(200)
    .umHeight(40)

// Minimum and maximum constraints
Text("Dynamic Card")
    .umWidth(min: 150)
    .umHeight(min: 50, max: 200)

// Explicit rect and square side dimensions
Rectangle()
    .umRect(300, 150)

Circle()
    .umSide(48)

// Force Dark Mode on a view hierarchy
CustomView()
    .umDark()

// Convenient dark card rectangle with padding
Text("Dark Card")
    .umDarkRect(200, 100)
```

---

### 25d. `UMUITextEditor`
A multi-line editor with the same rounded-rect border and focus glow as `UMUITextField`, an optional label above, a placeholder, and the same 0.3 s debounced binding. Requires macOS 13.

```swift
public init(
    label: String? = nil,
    placeholder: String = "",
    value: Binding<String>,
    size: UMUITextEditorSize = .small,   // .normal / .small
    minHeight: CGFloat = 60,
    maxHeight: CGFloat? = nil,
    isMonospaced: Bool = false,
    debounceInterval: TimeInterval = 0.3,   // 0 = write on every keystroke
    onSubmit: (() -> Void)? = nil
)
```

- **Sync:** keystrokes edit a local copy; `value` is written 0.3 s after the last keystroke, on blur, on disappear, and right before `onSubmit`.
- **⌘↩ Submit:** when `onSubmit` is set, ⌘↩ commits the text and calls it (macOS 14+, via `onKeyPress`). Plain ↩ inserts a newline.

```swift
UMUITextEditor(placeholder: "Type your answer…", value: $answer, minHeight: 44) { send() }
```

---

### 25d2. `UMUICodeEditor`
A monospaced editor for structured text (YAML, JSON, Markdown, plain text) backed by a TextKit 1 `NSTextView`: line-number ruler, regex syntax highlighting, the real AppKit undo manager (⌘Z), find bar, debounced binding and an optional file-drop handler. Requires macOS 13.

```swift
public init(
    text: Binding<String>,
    language: UMUICodeLanguage = .plainText,   // .plainText / .yaml / .json / .markdown
    controller: UMUICodeEditorController? = nil,
    fontSize: CGFloat = 12,
    isEditable: Bool = true,
    showsLineNumbers: Bool = true,
    debounceInterval: TimeInterval = 0.3,
    onDropFiles: (([URL]) -> Void)? = nil      // dropped files go here instead of inserting paths
)
```

- **Sync:** `text` is written 0.3 s after the last keystroke and when the editor loses focus or disappears. Changing `text` from outside replaces the content without an undo step.
- **Undoable rewrites:** `UMUICodeEditorController.replaceAll(with:actionName:)` replaces everything as one ⌘Z-able step (e.g. an AI conversion).
- **Highlighting:** `UMUICodeHighlighter.tokens(in:language:)` is pure and testable; colours are system colours (light/dark aware).

```swift
@StateObject private var editor = UMUICodeEditorController()
UMUICodeEditor(text: $content, language: .yaml, controller: editor) { urls in importFiles(urls) }
Button("Convert") { editor.replaceAll(with: yaml, actionName: "Convert to YAML") }
```

---

### 25e. `UMUIChatBubble`
A chat bubble for turn-by-turn threads. Requires macOS 12.

```swift
public init(
    _ text: String,
    role: UMUIChatBubbleRole,        // .outgoing, .incoming, .system
    header: String? = nil,           // caption above (author)
    footer: String? = nil,           // caption below (time)
    systemImage: String? = nil,
    maxBubbleWidth: CGFloat = 460
)
```

- `.outgoing`: right-aligned, accent background, black/white text by luminance.
- `.incoming`: left-aligned neutral card with a hairline border.
- `.system`: centered muted note, no card.
- Text is selectable.

---

### 25f. `UMUIStatusPill`
A tinted capsule badge for states, with an optional breathing dot for work in progress.

```swift
public init(
    _ title: String,
    systemImage: String? = nil,
    style: UMUIStatusPillStyle = .neutral,  // .neutral, .accent, .success, .warning, .danger, .custom(Color)
    isPulsing: Bool = false
)
```

```swift
UMUIStatusPill("Clarification in Progress", style: .warning, isPulsing: true)
UMUIStatusPill("Ready to Generate", systemImage: "checkmark.seal.fill", style: .success)
```

---

### 25g. `UMUIListRow`
A selectable sidebar/master-list row: leading symbol, title, optional subtitle, trailing accessory, hover and accent selection states.

```swift
// Trailing detail text
public init(title: String, subtitle: String? = nil, systemImage: String? = nil,
            detail: String? = nil, isSelected: Bool, action: @escaping () -> Void)

// Custom trailing accessory
public init(title: String, subtitle: String? = nil, systemImage: String? = nil,
            isSelected: Bool, action: @escaping () -> Void,
            @ViewBuilder trailing: () -> Trailing)
```

---

### 25h. `UMUIKeyValueEditor`
An editable key/value table built from debounced `UMUITextField` pairs, with remove buttons and an add button. Requires macOS 12.

```swift
public struct UMUIKeyValuePair: Identifiable, Equatable, Hashable, Sendable {
    public var id: UUID
    public var key: String
    public var value: String
}

public init(
    pairs: Binding<[UMUIKeyValuePair]>,
    keyPlaceholder: String = "Key",
    valuePlaceholder: String = "Value",
    addTitle: String = "Add",
    keyWidth: CGFloat = 110
)
```

---

### 25i. `UMUIInspectorRow`
A read-only label/value line for inspectors. Long values truncate in the middle; the full value is in the tooltip and in the **Copy** context menu.

```swift
public init(_ label: String, value: String, isMonospaced: Bool = false, labelWidth: CGFloat = 80)
public init(_ label: String, value: String, isMonospaced: Bool = false, labelWidth: CGFloat = 80,
            @ViewBuilder accessory: () -> Accessory)
```

```swift
UMUIInspectorRow("SHA-256", value: hash, isMonospaced: true) {
    UMUIStatusPill("Verified", systemImage: "checkmark.seal.fill", style: .success)
}
```

---

### 25j. `UMUIThreeColumnSplitView`
Sidebar / content / inspector layout on native resizable dividers (`HSplitView`). Side columns collapse when their binding turns `false`; the content column keeps `contentMinWidth`.

```swift
public init(
    showSidebar: Binding<Bool> = .constant(true),
    showInspector: Binding<Bool> = .constant(true),
    sidebarWidth: UMUIColumnWidth = .sidebar,       // 220 / 280 / 400
    inspectorWidth: UMUIColumnWidth = .inspector,   // 260 / 340 / 520
    contentMinWidth: CGFloat = 420,
    @ViewBuilder sidebar: () -> Sidebar,
    @ViewBuilder content: () -> Content,
    @ViewBuilder inspector: () -> Inspector
)
```

---

### 25j2. `UMUIStepBar`
Navigation bar for the phases of a workflow. Each step has an SF Symbol, a title and a state; any step can be selected at any time (free navigation). Selected step: tinted accent fill. Reaches `UMUIStepBar` from macOS 11; the automatic switch to icon-only needs macOS 13.

States (`UMUIStepState`): `.todo` (plain), `.done` (green check badge), `.warning` (orange dot: prerequisite missing), `.running` (pulsing accent dot).

```swift
public struct UMUIStep<ID: Hashable>: Identifiable {
    public init(id: ID, title: String, systemImage: String,
                state: UMUIStepState = .todo, help: String? = nil)
}

public init(
    steps: [UMUIStep<ID>],
    selection: Binding<ID>,
    isCompact: Bool = false,                 // icon-only with tooltips; also automatic when titles do not fit
    size: UMUISegmentedBarSize = .small,
    showsConnectors: Bool = true             // thin lines between steps
)
```

```swift
UMUIStepBar(
    steps: [
        UMUIStep(id: "product", title: "Product", systemImage: "shippingbox", state: .done),
        UMUIStep(id: "scene", title: "Scene", systemImage: "photo.on.rectangle"),
        UMUIStep(id: "generate", title: "Generate", systemImage: "sparkles", state: .running)
    ],
    selection: $phase,
    isCompact: !isGuided
)
```

Each entry is an accessible button labelled "Title, state". Steps are values: recompute the array from your model in a small subview so only the bar redraws.

---

### 25j3. `UMUISectionPicker`
The switch between the sections of a window, for the top of a sidebar: equal segments with an icon over a short name, a count badge in the corner of each (99+ past 99) and an optional ⌘ shortcut (shown in the tooltip). The selected segment has a sliding raised backdrop. macOS 12.

```swift
public struct UMUISectionPickerItem<ID: Hashable>: Identifiable {
    public init(id: ID, title: String, systemImage: String,
                badge: Int = 0, shortcut: KeyEquivalent? = nil)
}

public init(items: [UMUISectionPickerItem<ID>], selection: Binding<ID>)
```

```swift
UMUISectionPicker(items: [
    .init(id: "boards", title: "Boards", systemImage: "rectangle.stack", shortcut: "1"),
    .init(id: "videos", title: "Videos", systemImage: "film", badge: 3, shortcut: "2")
], selection: $section)
```

Each segment is an accessible button labelled "Title, count" and marked selected. When the names do not fit the width (macOS 13+), the segments show only their icons; the name stays in the tooltip and the accessibility label.

---

### 25k. `UMUIHexColorField` & Hex Helpers
A color token editor bound to a `#RRGGBB` string: system color-panel swatch plus an editable hex field. Invalid text never reaches the binding. Requires macOS 12.

```swift
public init(label: String? = nil, hex: Binding<String>, labelWidth: CGFloat = 80)

// Helpers
Color(umHex: "#1D3557")   // Color? — accepts #RGB, #RRGGBB, #RRGGBBAA
color.umHexString         // String? — "#RRGGBB" in sRGB
```

---

### 25l. `UMUIEmptyStateView`
A centered placeholder for empty lists, unselected panes and locked stages.

```swift
public init(
    systemImage: String,
    title: String,
    message: String? = nil,
    actionTitle: String? = nil,
    action: (() -> Void)? = nil
)
```

---

### 25m. `UMUIPopoverInfo`
A plain `info.circle` button that opens a styled popover with a longer explanation, so a paragraph of help text does not have to sit in the layout permanently: a bold centered title, an accent-tinted icon below it, then the text broken one sentence per line (via locale-aware sentence boundaries, so a decimal like `29.97` never causes a false break). Requires macOS 12.

```swift
public init(_ title: String, icon: String, text: String, width: CGFloat = 280)
```

```swift
UMUIPopoverInfo("Frame Rate", icon: "gauge.with.needle",
    text: "Rate is how often a frame is examined; a card lasts as long as the clip that should have been there, so 2 fps finds anything an editor would have noticed missing.")
```

---

### 25n. `UMUICopyableURLText` & `UMUICopyableLink`
A clickable URL / path text view that copies its string to the system pasteboard. On hover, text turns white with a hand pointer. On click, it turns accent color and displays a floating popover badge ("copied in the pasteboard") that stays for 1 second, then smoothly fades out over 1 second back to the base or hover color.

```swift
public init(
    _ url: String,
    displayText: String? = nil,
    isEnabled: Bool = true,
    font: Font = .system(size: 11),
    popoverText: String = "copied in the pasteboard",
    baseColor: Color = .secondary,
    hoverColor: Color = .white,
    accentColor: Color? = nil,
    lineLimit: Int? = 1,
    truncationMode: Text.TruncationMode = .middle,
    onCopy: ((String) -> Void)? = nil
)
```

```swift
UMUICopyableURLText("https://github.com/shylock74/UMUIControls")
UMUICopyableURLText(package.urlOrPath, isEnabled: !package.isLocal)
```

---

### 25o. `UMUILabeledRow`
The label column of the UMUIControls widgets, followed by any control and a trailing spacer. Use it for a control with no label of its own (a searchable picker, a drop area, a pair of fields) so it lines up with the rows around it.

```swift
public init(
    _ label: String,
    size: UMUILabeledRowSize = .small,      // .normal / .small
    labelWidth: CGFloat = 80,
    alignment: VerticalAlignment = .center,
    @ViewBuilder content: () -> Content
)
```

```swift
UMUILabeledRow("Codec", labelWidth: 80) {
    UMUISearchablePicker(items: codecs, selection: $codec)
}
```

---

### 25p. `UMUIColorWell`
The plain "pick any color" row of a settings form: optional label, the system color well, and the picked color written as `#RRGGBB` (plus its opacity when `supportsOpacity` is on). Bound to a SwiftUI `Color`; bridge other color types at the call site.

```swift
public init(
    label: String? = nil,
    color: Binding<Color>,
    supportsOpacity: Bool = false,
    showsValue: Bool = true,
    size: UMUIColorWellSize = .small,       // .normal / .small
    labelWidth: CGFloat = 80
)
```

```swift
UMUIColorWell(label: "Background", color: $background, supportsOpacity: true)
```

---

### 25q. `UMUINumberField`
A numeric field without a slider, for values with no natural slider range (a frame width, a custom frame rate). Same rounded-rect border and focus glow as `UMUITextField`, optional trailing unit. Requires macOS 12.

```swift
// Double
public init(label: String? = nil, value: Binding<Double>, range: ClosedRange<Double> = ...,
            decimals: Int = 0, unit: String? = nil, size: UMUINumberFieldSize = .small,
            labelWidth: CGFloat = 80, fieldWidth: CGFloat = 64)

// Int
public init(label: String? = nil, value: Binding<Int>, range: ClosedRange<Int> = ...,
            unit: String? = nil, size: UMUINumberFieldSize = .small,
            labelWidth: CGFloat = 80, fieldWidth: CGFloat = 64)
```

- **Commit Only:** `value` is written on **Enter/Return**, **blur** and **disappear**, clamped to `range` and rounded to `decimals`.
- **Invalid Input:** unparsable text reverts to the last committed value. Both `,` and `.` are accepted as decimal separator.
- **Outside Changes:** a new `value` from outside replaces the text, but never while the field has focus.

---

### 25r. `UMUIFontSelector` & `UMUIFontCatalog`
A font chooser: searchable family list, then the family's faces and a size control when their bindings are passed. Changing the family moves the face to the new family's first face whenever the old one does not exist there. Requires macOS 12.

```swift
public init(
    label: String = "Font",
    family: Binding<String>,
    face: Binding<String>? = nil,           // nil hides the face row
    size: Binding<Double>? = nil,           // nil hides the size row
    sizeRange: ClosedRange<Double> = 8...200,
    labelWidth: CGFloat = 80
)
```

```swift
UMUIFontSelector(family: $font.family, face: $font.face, size: $font.size.umDouble, sizeRange: 10...200)
```

`UMUIFontCatalog.families` lists the installed families; `UMUIFontCatalog.faces(of:)` returns a family's faces (cached).

---

### 25s. `UMUIToggleTextField`
A `UMUISmallSwitch` in the label column followed, while on, by a `UMUITextField` — an optional piece of text such as a file-name prefix.

```swift
public init(
    _ title: String,
    isOn: Binding<Bool>,
    text: Binding<String>,
    placeholder: String = "",
    labelWidth: CGFloat = 80,
    fieldWidth: CGFloat? = nil              // nil takes the remaining space
)
```

---

### 25t. `UMUISheetButton` & `UMUISheetContainer`
A button that presents its content in a sheet with a header (title and close glyph) and a footer with an accent **Close** button. Esc and Return close it.

```swift
public enum UMUISheetButtonKind {
    case mini(UMUIMiniButtonStyle)                                   // UMUIMiniButton
    case capsule(UMUICapsuleButtonStyle, UMUICapsuleButtonSize)      // UMUICapsuleButton
}

public init(
    _ title: String,
    systemImage: String? = nil,
    sheetTitle: String? = nil,              // defaults to the button title
    kind: UMUISheetButtonKind = .mini(.gray),
    closeTitle: String = "Close",
    onClose: (() -> Void)? = nil,
    @ViewBuilder content: @escaping () -> SheetContent
)
```

`UMUISheetContainer(title:closeTitle:isPresented:content:)` is the same chrome, for a sheet presented by other means.

---

### 25u. `UMUIFileDropArea`
A `UMUIDropArea` that handles the drop itself, bound to an optional `URL`. It accepts one file (optionally restricted to some extensions) or one folder, opens an `NSOpenPanel` on click, shows the chosen item's name and offers a clear button. Requires macOS 12.

```swift
public enum UMUIFileDropKind {
    case file(extensions: [String])         // [] accepts any file
    case folder
}

public init(
    url: Binding<URL?>,
    kind: UMUIFileDropKind = .file(extensions: []),
    prompt: String = "Drop here or click to choose",
    title: String = "",
    icon: String? = nil,                    // defaults to a document or a folder symbol
    isClearable: Bool = true
)
```

`UMUIDropArea` gained a `placeholder` parameter (default `"Drop items here"`), the text shown while `subtitle` is `nil`.

---

### 25v. `UMUIWindow`
Opens a SwiftUI view in a standalone window, one window per id: showing an id that is already open brings that window to the front.

```swift
UMUIWindow.show(id: "app.dictionaries", title: "Dictionaries", resizable: true) {
    DictionaryManagerView()
}
UMUIWindow.close(id: "app.dictionaries")
```

---

### 25w. Binding Helpers

```swift
$settings.maxLines.umDouble          // Binding<Int> → Binding<Double>, rounded on write
$margins.leftP.umDefault(0.05)        // Binding<T?> → Binding<T>, reading a default for nil
```

---

### 25x. `UMUILayoutConfig`
Layout metrics (label widths, window sizes, ...) read at run time from a **UM User Interface Configurator** project — the `.umuic` JSON file bundled with the app. While the Configurator edits the project it broadcasts every change over `DistributedNotificationCenter`; an observing `UMUILayoutConfig` republishes, so a Debug build can be retuned live. A dependency-free port of UMSwiftUI's `UMConfig`: same file, same broadcast (`ulti.media.umuic.broadcast.<bundle id without dots>`), same group / key names.

```swift
public static let shared: UMUILayoutConfig        // UMConfigurator.umuic in the main bundle

public init(configFileName: String = "UMConfigurator", bundle: Bundle = .main, observesConfigurator: Bool = true)

public func double(_ group: String, _ key: String, def: Double? = nil) -> Double
public func double(_ group: String, _ key: String, min: Double) -> Double
public func int(_ group: String, _ key: String, def: Int? = nil) -> Int
public func int(_ group: String, _ key: String, min: Int) -> Int
public func string(_ group: String, _ key: String, def: String = "") -> String
public func bool(_ group: String, _ key: String, def: Bool? = nil) -> Bool
public func pointSize(_ group: String, _ key: String, def: CGPoint = .zero) -> CGPoint
```

Declare the metrics in an extension — the project in Debug, the baked value in Release — and observe the shared instance:

```swift
extension UMUILayoutConfig {
    var settingsWindow_labelW: Double {
    #if DEBUG
        double("settingsWindow", "labelW")
    #else
        132.0
    #endif
    }
}

struct SettingsRow: View {
    @ObservedObject private var layout = UMUILayoutConfig.shared
    var body: some View {
        UMUITextField(label: "Name", value: $name, labelWidth: layout.settingsWindow_labelW)
    }
}
```

Group and key follow the Configurator's identifier rule: leading digits dropped, first letter lowercased, spaces removed with the next letter capitalized ("Settings Window" → `settingsWindow`).

---

## 26. Helper Extensions

#### Text Elements
- **`UMUICaptionText`**: `Text` view formatted using `.caption` font.
- **`UMUICaptionGrayText`**: `Text` view formatted using `.caption` font and `.secondary` foreground color.
- **`CaptionText`**: A backward-compatible typealias pointing to `UMUICaptionGrayText`.

#### Color Utilities
- **`Color.darkGray`**: Custom hardcoded static dark gray `Color(white: 0.2)`.
- **`Color.mildDarkGray`**: Custom mild dark gray color `Color(white: 0.3)`.
- **`Color.boxGray`**: Custom dark gray background `Color(white: 0.15)` for cards.
- **`Color.contrastingTextColor(in: EnvironmentValues)`**: Computes relative luminance and resolves `.black` or `.white` dynamically depending on light/dark mode and surrounding values.

---

## Theming & Integration

The library relies entirely on system-aware styling rather than hardcoded themes. To globally override or configure the visual appearance of all components in your application, apply standard SwiftUI modifiers to the parent viewport:

```swift
ContentView()
    .tint(.purple)                 // Customizes accent colors
    .colorScheme(.dark)            // Forces dark mode adaptations
```

---

### `UMUIMasonryGrid`

A gallery of equal-width columns (macOS 14+). Every item keeps its own proportions and goes into the shortest column, so the heights even out as items are added. The number of columns follows the available width; `columnWidth` is the width a column is meant to have, and the real one fills the row. Put it in a `ScrollView`; it sizes each tile itself (column width, height from the ratio), so `content` only draws.

```swift
ScrollView {
    UMUIMasonryGrid(photos, columnWidth: 220, spacing: 8,
                    aspectRatio: { CGFloat($0.width) / CGFloat($0.height) }) { photo in
        PhotoView(photo)
    }
}
```

Ratios are limited to 0.4 ... 2.5 and an unknown one (`nil`) is square. The placement rules live in `UMUIMasonryLayout` (`columns`, `columnCount`, `columnWidth`, `clampedRatio`), apart from any view.

## UMUIAccordion & UMUIAccordionSection
Mutually-exclusive collapsible section container for dense inspector panels. Tapping a header expands its section and collapses any previously open section; folded content is lazily omitted until expanded. Supports optional SF Symbol icons and right-aligned status badges (e.g., `"ON"`, summary labels) visible even when collapsed.

## UMUIRangeBar
One-line In / Out bar for a time range: the In point, the (optional) range length and the Out point, with a button on each side that sets the point at the playhead and an optional reset button. Stateless and format-agnostic: the host passes the texts already formatted.

```swift
UMUIRangeBar(inText: "00:00:12:05", outText: "00:01:40:00", durationText: "00:01:27:20",
             onSetIn: { setIn () }, onSetOut: { setOut () }, onReset: { resetRange () })
```

Parameters: `inText`, `outText`, `durationText: String? = nil`, `onSetIn`, `onSetOut`, `onReset: (() -> Void)? = nil` (the reset button shows only when set). Built on `UMUIIconButton`.
