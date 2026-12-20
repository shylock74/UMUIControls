//
//  UMUISectionPicker.swift
//  UMUIControls
//
//  The switch between the sections of a window: equal segments with an icon over a short
//  name, a count badge in the corner of each, and an optional ⌘ shortcut. Made for the top
//  of a sidebar, where a row of tabs would be too wide and a list too tall. When the names
//  do not fit the width (a narrow sidebar, many sections), the segments show only their
//  icons; the name stays in the tooltip and in the accessibility label.
//

import SwiftUI

/// One section of `UMUISectionPicker`.
@available(macOS 12.0, *)
public struct UMUISectionPickerItem<ID: Hashable>: Identifiable {
    public let id: ID
    public let title: String
    public let systemImage: String
    /// Shown in the corner when above zero (99+ past 99).
    public let badge: Int
    /// Selects the section with ⌘ and this key.
    public let shortcut: KeyEquivalent?

    public init(id: ID, title: String, systemImage: String, badge: Int = 0, shortcut: KeyEquivalent? = nil) {
        self.id = id
        self.title = title
        self.systemImage = systemImage
        self.badge = badge
        self.shortcut = shortcut
    }
}

/// Segments with icon and name, for the sections of a window.
///
/// Usage:
/// ```swift
/// UMUISectionPicker(items: [
///     .init(id: "boards", title: "Boards", systemImage: "rectangle.stack", shortcut: "1"),
///     .init(id: "videos", title: "Videos", systemImage: "film", badge: 3, shortcut: "2"),
/// ], selection: $section)
/// ```
@available(macOS 12.0, *)
public struct UMUISectionPicker<ID: Hashable>: View {
    public let items: [UMUISectionPickerItem<ID>]
    @Binding public var selection: ID

    @Namespace private var namespace
    @State private var hovered: ID?

    public init(items: [UMUISectionPickerItem<ID>], selection: Binding<ID>) {
        self.items = items
        self._selection = selection
    }

    public var body: some View {
        // ViewThatFits measures the ideal width: with names, the sum of the names
        if #available(macOS 13.0, *) {
            ViewThatFits(in: .horizontal) {
                bar(showsTitles: true)
                bar(showsTitles: false)
            }
        } else {
            bar(showsTitles: true)
        }
    }

    private func bar(showsTitles: Bool) -> some View {
        HStack(spacing: 2) {
            ForEach(items) { item in
                segment(item, showsTitle: showsTitles)
            }
        }
        .padding(2)
        .background(RoundedRectangle(cornerRadius: 8).fill(Color.secondary.opacity(0.08)))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.secondary.opacity(0.15), lineWidth: 0.5))
        .accessibilityElement(children: .contain)
    }

    @ViewBuilder
    private func segment(_ item: UMUISectionPickerItem<ID>, showsTitle: Bool) -> some View {
        let selected = item.id == selection
        let button = Button {
            withAnimation(.spring(response: 0.26, dampingFraction: 0.8)) { selection = item.id }
        } label: {
            VStack(spacing: 2) {
                Image(systemName: item.systemImage)
                    .font(.system(size: 14, weight: .medium))
                    .frame(height: 16)
                if showsTitle {
                    Text(item.title)
                        .font(.system(size: 10, weight: selected ? .semibold : .regular))
                        .lineLimit(1)
                }
            }
            .foregroundColor(selected ? .accentColor : .secondary)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 3)
            .padding(.vertical, showsTitle ? 5 : 7)
            .background {
                if selected {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color(.controlBackgroundColor))
                        .shadow(color: .black.opacity(0.12), radius: 1, y: 0.5)
                        .matchedGeometryEffect(id: "selectedSection", in: namespace)
                } else if hovered == item.id {
                    RoundedRectangle(cornerRadius: 6).fill(Color.primary.opacity(0.04))
                }
            }
            // Inside the segment, in its corner: the bar never clips it
            .overlay(alignment: .topTrailing) {
                if item.badge > 0 {
                    Text(item.badge > 99 ? "99+" : "\(item.badge)")
                        .font(.system(size: 9, weight: .semibold).monospacedDigit())
                        .foregroundColor(.white)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 1)
                        .background(Capsule().fill(Color.accentColor))
                        .padding(.top, 2)
                        .padding(.trailing, 2)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { hovered = $0 ? item.id : (hovered == item.id ? nil : hovered) }
        .accessibilityLabel(item.badge > 0 ? "\(item.title), \(item.badge)" : item.title)
        .accessibilityAddTraits(selected ? .isSelected : [])

        if let key = item.shortcut {
            button
                .keyboardShortcut(key, modifiers: .command)
                .help("\(item.title) (⌘\(String(key.character).uppercased()))")
        } else {
            button.help(item.title)
        }
    }
}
