# UMUIControls — Walkthrough

## Executive Summary

**UMUIControls** is the shared SwiftUI control library of the Ulti.Media macOS apps. One accent-aware, dark-first, dense set of controls, so every app looks and behaves the same.

**Who it is for:** the author's own apps (DC2, LUT Explorer, Snip, ProductPlace…). Each app uses the library everywhere an equivalent exists and keeps AppKit only where none does.

**Value:** one visual language, no per-app one-off controls, fixes and performance work done once.

Distribution: Swift Package (`https://github.com/shylock74/UMUIControls`), tagged releases (`1.0.x`). Apps pin a tag; the component reference lives in `README.md`.

---

## Package Layout

- `Sources/UMUIControls/Controls/` — one file per control (some in subfolders: `UMUITabBarUIView/`, `UMUIDisclosureGroup/`, `UMUIHSpacer/`, `UMUILeftObjectView/`, `UMUICodeEditor/`).
- `Sources/UMUIControls/Helpers/` — binding helpers, colors, layout config, `UMUIWindow`.
- `Tests/` — unit tests.

---

## Conventions

- Public controls are `public struct` views, `@available(macOS 11.0, *)`, with a documented `public init`.
- Two sizes (`.normal`, `.small`); default `.small`.
- Colors come from the accent (`.tint` at the app root); semantic colors (green done, orange warning, red error) stay separate.
- Label columns use `labelWidth` and never truncate.
- Performance: no `TimelineView` for looping animation (use opacity/`repeatForever` or Core Animation), build decorations only when active, keep view inputs small so redraws stay local.
- Each control ends with a `#if DEBUG` preview.

---

## Feature Deep-Dive: the phase bar (`UMUIStepBar`)

- **What it does:** a bar of workflow phases with icon, title and state (todo / done / warning / running). Free navigation: any phase opens at any time. Icon-only mode for expert users or narrow windows.
- **Problem solved:** apps with a multi-stage flow (import → generate → pick → export) hid the stages in tabs and sheets; the bar makes the whole path and its progress visible at once.
- **Use:** build `[UMUIStep]` from your model, bind the selected id, set `isCompact` from a user preference. See `README.md` §25j2.
- **Used by:** ProductPlace (Product · Scene · Generate · Pick · Video · Export).

---

## Feature Deep-Dive: sections and toolbar views (1.0.5)

- `UMUISectionPicker` (`Controls/UMUISectionPicker.swift`) switches the sections of a window from the top of a sidebar. Items are values (`UMUISectionPickerItem`): id, title, SF Symbol, badge, ⌘ key. The selected backdrop slides with `matchedGeometryEffect`; the badge sits inside the segment so the bar never clips it.
- `UMUISegmentedBar(titleOnlySelected:)` shows the title only on the selected segment and the icon alone on the others (tooltip = title). It keeps a bar of five views short enough for the middle of a toolbar.

## How to Add a Control

1. Create `Controls/UMUIName.swift` following the conventions above.
2. `swift build` with a full Xcode toolchain (`DEVELOPER_DIR=/Applications/Xcode-….app/Contents/Developer swift build`); the Command Line Tools alone cannot build SwiftUI macros.
3. Add a README section and table-of-contents entry; update this walkthrough if the control introduces a new paradigm.
4. Commit and push `main`, tag the next patch version, then update the pin in the apps that need it.

---

## Where to Look

- Component API: `README.md`.
- Layout of apps built on it: each app's own `WalkThrough.md`.
