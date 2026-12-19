//
//  UMUIDocumentTabStrip.swift
//  UMUIControls
//
//  A compact, scrollable horizontal document/browser tab strip with pin state,
//  loading indicator, hover close button, add button, and customizable context menu.
//

import SwiftUI

/// Model representing one tab inside `UMUIDocumentTabStrip`.
@available(macOS 11.0, *)
public struct UMUIDocumentTabItem: Identifiable, Equatable, Sendable {
    public let id: UUID
    public var title: String
    public var isPinned: Bool
    public var isLoading: Bool
    public var systemImage: String?

    public init(
        id: UUID,
        title: String,
        isPinned: Bool = false,
        isLoading: Bool = false,
        systemImage: String? = nil
    ) {
        self.id = id
        self.title = title
        self.isPinned = isPinned
        self.isLoading = isLoading
        self.systemImage = systemImage
    }
}

/// A compact, dark-calibrated horizontal tab strip for multi-tab macOS workspaces.
@available(macOS 11.0, *)
public struct UMUIDocumentTabStrip<MenuContent: View>: View {
    public let items: [UMUIDocumentTabItem]
    public let selectedID: UUID?
    public let onSelect: (UUID) -> Void
    public let onClose: (UUID) -> Void
    public let onAdd: (() -> Void)?
    public let contextMenuContent: (UMUIDocumentTabItem) -> MenuContent

    @Environment(\.umuiTheme) private var theme

    public init(
        items: [UMUIDocumentTabItem],
        selectedID: UUID?,
        onSelect: @escaping (UUID) -> Void,
        onClose: @escaping (UUID) -> Void,
        onAdd: (() -> Void)? = nil,
        @ViewBuilder contextMenu: @escaping (UMUIDocumentTabItem) -> MenuContent
    ) {
        self.items = items
        self.selectedID = selectedID
        self.onSelect = onSelect
        self.onClose = onClose
        self.onAdd = onAdd
        self.contextMenuContent = contextMenu
    }

    public var body: some View {
        HStack(spacing: 4) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(items) { item in
                        UMUIDocumentTabChip(
                            item: item,
                            isSelected: item.id == selectedID,
                            onSelect: { onSelect(item.id) },
                            onClose: { onClose(item.id) }
                        )
                        .contextMenu {
                            contextMenuContent(item)
                        }
                    }
                }
                .padding(.vertical, 3)
            }

            if let onAdd {
                UMUIIconButton("plus", help: "Nuova Scheda") {
                    onAdd()
                }
            }
        }
        .padding(.horizontal, 8)
        .frame(height: 30)
        .background(theme.surfacePanel)
    }
}

@available(macOS 11.0, *)
public extension UMUIDocumentTabStrip where MenuContent == EmptyView {
    init(
        items: [UMUIDocumentTabItem],
        selectedID: UUID?,
        onSelect: @escaping (UUID) -> Void,
        onClose: @escaping (UUID) -> Void,
        onAdd: (() -> Void)? = nil
    ) {
        self.init(
            items: items,
            selectedID: selectedID,
            onSelect: onSelect,
            onClose: onClose,
            onAdd: onAdd,
            contextMenu: { _ in EmptyView() }
        )
    }
}

@available(macOS 11.0, *)
private struct UMUIDocumentTabChip: View {
    let item: UMUIDocumentTabItem
    let isSelected: Bool
    let onSelect: () -> Void
    let onClose: () -> Void

    @Environment(\.umuiTheme) private var theme
    @State private var isHovered = false

    private var chipFill: Color {
        if isSelected { return theme.surfaceRaised }
        if isHovered { return theme.surfaceHover.opacity(0.65) }
        return Color.clear
    }

    private var chipStroke: Color {
        if isSelected { return theme.accentFill.opacity(0.55) }
        if isHovered { return theme.strokeSubtle }
        return Color.clear
    }

    var body: some View {
        HStack(spacing: 5) {
            if item.isPinned {
                Image(systemName: "pin.fill")
                    .font(.system(size: 8, weight: .bold))
                    .foregroundColor(theme.accentText)
            }

            if item.isLoading {
                ProgressView()
                    .controlSize(.mini)
                    .scaleEffect(0.75)
                    .frame(width: 11, height: 11)
            } else if let symbol = item.systemImage {
                Image(systemName: symbol)
                    .font(.system(size: 9))
                    .foregroundColor(isSelected ? theme.accentText : theme.textSecondary)
            }

            Text(item.title.isEmpty ? "Nuova Scheda" : item.title)
                .font(.system(size: 11, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? theme.textPrimary : theme.textSecondary)
                .lineLimit(1)
                .frame(maxWidth: item.isPinned ? 84 : 156, alignment: .leading)

            if !item.isPinned {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(theme.textSecondary)
                        .frame(width: 14, height: 14)
                        .background(
                            Circle()
                                .fill(isHovered ? theme.surfaceHover : Color.clear)
                        )
                }
                .buttonStyle(.plain)
                .opacity(isHovered || isSelected ? 1 : 0.35)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: theme.radiusControl)
                .fill(chipFill)
        )
        .overlay(
            RoundedRectangle(cornerRadius: theme.radiusControl)
                .stroke(chipStroke, lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture(perform: onSelect)
        .onHover { isHovered = $0 }
    }
}
