//
//  UMUIStepBar.swift
//  UMUIControls
//
//  A phase / step navigation bar: one entry per phase of a workflow, each with an
//  SF Symbol, a title and a state (todo, done, warning, running). Free navigation:
//  any step can be selected at any time. Collapses to icon-only when asked, or
//  automatically when the offered width is too small.
//

import SwiftUI

/// The state of one step of a `UMUIStepBar`.
@available(macOS 11.0, *)
public enum UMUIStepState: Sendable, Equatable {
    /// Not done yet: neutral.
    case todo

    /// Completed: green check.
    case done

    /// A prerequisite is missing or something needs attention: orange dot.
    case warning

    /// Work in progress: pulsing accent dot.
    case running
}

/// One step of a `UMUIStepBar`.
@available(macOS 11.0, *)
public struct UMUIStep<ID: Hashable>: Identifiable {
    /// Identifier, also the value bound to the selection.
    public let id: ID

    /// Title shown next to the symbol (tooltip in compact mode).
    public var title: String

    /// SF Symbol name.
    public var systemImage: String

    /// Current state.
    public var state: UMUIStepState

    /// Optional tooltip, replaces the title in the tooltip.
    public var help: String?

    public init(
        id: ID,
        title: String,
        systemImage: String,
        state: UMUIStepState = .todo,
        help: String? = nil
    ) {
        self.id = id
        self.title = title
        self.systemImage = systemImage
        self.state = state
        self.help = help
    }
}

/// A navigation bar for the phases of a workflow.
///
/// ```swift
/// UMUIStepBar(
///     steps: [
///         UMUIStep(id: "product", title: "Product", systemImage: "shippingbox", state: .done),
///         UMUIStep(id: "scene", title: "Scene", systemImage: "photo.on.rectangle")
///     ],
///     selection: $phase
/// )
/// ```
@available(macOS 11.0, *)
public struct UMUIStepBar<ID: Hashable>: View {
    private let steps: [UMUIStep<ID>]
    @Binding private var selection: ID
    private let isCompact: Bool
    private let size: UMUISegmentedBarSize
    private let showsConnectors: Bool

    @State private var hovered: ID?

    /// Creates a step bar.
    /// - Parameters:
    ///   - steps: The steps, in order.
    ///   - selection: The selected step id.
    ///   - isCompact: Icon-only entries with tooltips. When `false` the bar still
    ///     switches to icon-only by itself if the titles do not fit (macOS 13+).
    ///   - size: Entry size.
    ///   - showsConnectors: Thin lines between entries.
    public init(
        steps: [UMUIStep<ID>],
        selection: Binding<ID>,
        isCompact: Bool = false,
        size: UMUISegmentedBarSize = .small,
        showsConnectors: Bool = true
    ) {
        self.steps = steps
        self._selection = selection
        self.isCompact = isCompact
        self.size = size
        self.showsConnectors = showsConnectors
    }

    public var body: some View {
        if isCompact {
            deck(compact: true)
        } else if #available(macOS 13.0, *) {
            ViewThatFits(in: .horizontal) {
                deck(compact: false)
                    .fixedSize(horizontal: true, vertical: false)
                deck(compact: true)
            }
        } else {
            deck(compact: false)
        }
    }

    private func deck(compact: Bool) -> some View {
        HStack(spacing: 2) {
            ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                if index > 0 && showsConnectors {
                    Rectangle()
                        .fill(Color.secondary.opacity(0.25))
                        .frame(width: compact ? 6 : 10, height: 1)
                }
                entry(step, compact: compact)
            }
        }
        .padding(2)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.secondary.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.secondary.opacity(0.15), lineWidth: 0.5)
        )
    }

    private func entry(_ step: UMUIStep<ID>, compact: Bool) -> some View {
        let isSelected = selection == step.id
        let normal = size == .normal
        return Button {
            if selection != step.id { selection = step.id }
        } label: {
            HStack(spacing: 5) {
                UMUIStepGlyph(systemImage: step.systemImage, state: step.state, size: normal ? 13 : 11)
                if !compact {
                    Text(step.title)
                        .font(normal ? .body.bold() : .caption.bold())
                        .lineLimit(1)
                }
            }
            .foregroundColor(isSelected ? Color.accentColor : Color.secondary)
            .padding(.horizontal, compact ? (normal ? 11 : 9) : (normal ? 14 : 10))
            .padding(.vertical, normal ? 6 : 4)
        }
        .buttonStyle(.plain)
        .contentShape(Rectangle())
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(isSelected
                      ? Color.accentColor.opacity(0.16)
                      : (hovered == step.id ? Color.primary.opacity(0.05) : Color.clear))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 4)
                .stroke(isSelected ? Color.accentColor.opacity(0.35) : Color.clear, lineWidth: 0.5)
        )
        .onHover { hovering in
            hovered = hovering ? step.id : (hovered == step.id ? nil : hovered)
        }
        .help(step.help ?? step.title)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("\(step.title), \(Self.stateName(step.state))"))
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }

    private static func stateName(_ state: UMUIStepState) -> String {
        switch state {
        case .todo:    return "to do"
        case .done:    return "done"
        case .warning: return "needs attention"
        case .running: return "in progress"
        }
    }
}

/// The symbol of a step with its state badge.
@available(macOS 11.0, *)
private struct UMUIStepGlyph: View {
    let systemImage: String
    let state: UMUIStepState
    let size: CGFloat

    @State private var pulse = false

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: size))
            .overlay(badge, alignment: .topTrailing)
    }

    @ViewBuilder
    private var badge: some View {
        switch state {
        case .todo:
            EmptyView()
        case .done:
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: size * 0.62))
                .foregroundColor(.green)
                .background(Circle().fill(Color(.windowBackgroundColor)).padding(1))
                .offset(x: 5, y: -4)
        case .warning:
            Circle()
                .fill(Color.orange)
                .frame(width: 6, height: 6)
                .offset(x: 3, y: -2)
        case .running:
            Circle()
                .fill(Color.accentColor)
                .frame(width: 6, height: 6)
                .opacity(pulse ? 0.25 : 1.0)
                .animation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true), value: pulse)
                .onAppear { pulse = true }
                .offset(x: 3, y: -2)
        }
    }
}

// MARK: - Previews

#if DEBUG
@available(macOS 11.0, *)
struct UMUIStepBar_Previews: PreviewProvider {
    struct Demo: View {
        @State var selection = "scene"
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                UMUIStepBar(
                    steps: [
                        UMUIStep(id: "product", title: "Product", systemImage: "shippingbox", state: .done),
                        UMUIStep(id: "scene", title: "Scene", systemImage: "photo.on.rectangle"),
                        UMUIStep(id: "generate", title: "Generate", systemImage: "sparkles", state: .running),
                        UMUIStep(id: "pick", title: "Pick", systemImage: "square.grid.2x2", state: .warning),
                        UMUIStep(id: "export", title: "Export", systemImage: "square.and.arrow.up")
                    ],
                    selection: $selection
                )
                UMUIStepBar(
                    steps: [
                        UMUIStep(id: "product", title: "Product", systemImage: "shippingbox", state: .done),
                        UMUIStep(id: "scene", title: "Scene", systemImage: "photo.on.rectangle"),
                        UMUIStep(id: "generate", title: "Generate", systemImage: "sparkles")
                    ],
                    selection: $selection,
                    isCompact: true
                )
            }
            .padding(20)
        }
    }

    static var previews: some View {
        Demo()
    }
}
#endif
