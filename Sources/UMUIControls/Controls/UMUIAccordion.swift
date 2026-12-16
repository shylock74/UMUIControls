//
//  UMUIAccordion.swift
//  UMUIControls
//
//  Mutually-exclusive collapsible section container (accordion) for dense inspector panels.
//  Opening one section automatically closes any previously open section; folded content is
//  not built until expanded.
//

import SwiftUI

/// Internal environment bridge connecting `UMUIAccordion` to its child `UMUIAccordionSection`s.
@available(macOS 11.0, *)
struct UMUIAccordionContext {
	var isExpanded: (AnyHashable) -> Bool
	var toggle: (AnyHashable) -> Void
}

@available(macOS 11.0, *)
private struct UMUIAccordionContextKey: EnvironmentKey {
	static let defaultValue: UMUIAccordionContext? = nil
}

@available(macOS 11.0, *)
extension EnvironmentValues {
	var umAccordionContext: UMUIAccordionContext? {
		get { self[UMUIAccordionContextKey.self] }
		set { self[UMUIAccordionContextKey.self] = newValue }
	}
}

/// Coordinates a vertical stack of `UMUIAccordionSection` items so at most one section is open at a time.
///
/// Usage:
/// ```swift
/// @State private var openSection: MySection? = .typography
///
/// UMUIAccordion(selection: $openSection) {
///     UMUIAccordionSection(id: MySection.typography, title: "Typography", systemImage: "textformat") {
///         ...
///     }
///     UMUIAccordionSection(id: MySection.color, title: "Color & Shadow", systemImage: "paintpalette") {
///         ...
///     }
/// }
/// ```
@available(macOS 11.0, *)
public struct UMUIAccordion<ID: Hashable, Content: View>: View {
	@Binding private var selection: ID?
	private let allowEmpty: Bool
	private let spacing: CGFloat
	private let content: () -> Content

	/// Creates an accordion driven by an external selection binding.
	/// - Parameters:
	///   - selection: Currently expanded section identifier (`nil` when all sections are collapsed).
	///   - allowEmpty: When `true` (default), tapping the open section collapses it. When `false`, one section always remains open.
	///   - spacing: Vertical spacing between sections (default `8`).
	///   - content: Child `UMUIAccordionSection` views.
	public init(
		selection: Binding<ID?>,
		allowEmpty: Bool = true,
		spacing: CGFloat = 8,
		@ViewBuilder content: @escaping () -> Content
	) {
		self._selection = selection
		self.allowEmpty = allowEmpty
		self.spacing = spacing
		self.content = content
	}

	public var body: some View {
		let context = UMUIAccordionContext(
			isExpanded: { candidate in
				guard let current = selection else { return false }
				return AnyHashable(current) == candidate
			},
			toggle: { candidate in
				guard let typed = candidate.base as? ID else { return }
				withAnimation(.easeInOut(duration: 0.16)) {
					if selection == typed {
						if allowEmpty {
							selection = nil
						}
					} else {
						selection = typed
					}
				}
			}
		)

		VStack(alignment: .leading, spacing: spacing) {
			content()
		}
		.environment(\.umAccordionContext, context)
	}
}

/// A single collapsible card inside a `UMUIAccordion` (or bound directly to a `Binding<ID?>`).
///
/// Visual language matches `UMUISection` (subtle rounded border, divider, compact padding)
/// with a clickable header, rotating chevron, optional SF Symbol icon, and optional status badge.
@available(macOS 11.0, *)
public struct UMUIAccordionSection<ID: Hashable, Content: View>: View {
	public let id: ID
	public let title: String
	public let systemImage: String?
	public let badge: String?
	public let badgeHighlighted: Bool
	public let size: UMUISectionSize
	private let explicitSelection: Binding<ID?>?
	private let allowEmpty: Bool
	private let content: () -> Content

	@Environment(\.umAccordionContext) private var accordionContext

	/// Creates a section controlled by an enclosing `UMUIAccordion`.
	public init(
		id: ID,
		title: String,
		systemImage: String? = nil,
		badge: String? = nil,
		badgeHighlighted: Bool = false,
		size: UMUISectionSize = .small,
		@ViewBuilder content: @escaping () -> Content
	) {
		self.id = id
		self.title = title
		self.systemImage = systemImage
		self.badge = badge
		self.badgeHighlighted = badgeHighlighted
		self.size = size
		self.explicitSelection = nil
		self.allowEmpty = true
		self.content = content
	}

	/// Creates a section bound directly to a shared `selection` binding without an enclosing `UMUIAccordion`.
	public init(
		id: ID,
		selection: Binding<ID?>,
		title: String,
		systemImage: String? = nil,
		badge: String? = nil,
		badgeHighlighted: Bool = false,
		allowEmpty: Bool = true,
		size: UMUISectionSize = .small,
		@ViewBuilder content: @escaping () -> Content
	) {
		self.id = id
		self.title = title
		self.systemImage = systemImage
		self.badge = badge
		self.badgeHighlighted = badgeHighlighted
		self.size = size
		self.explicitSelection = selection
		self.allowEmpty = allowEmpty
		self.content = content
	}

	private var isOpen: Bool {
		if let explicitSelection {
			return explicitSelection.wrappedValue == id
		}
		return accordionContext?.isExpanded(AnyHashable(id)) ?? false
	}

	private func toggle() {
		if let explicitSelection {
			withAnimation(.easeInOut(duration: 0.16)) {
				if explicitSelection.wrappedValue == id {
					if allowEmpty {
						explicitSelection.wrappedValue = nil
					}
				} else {
					explicitSelection.wrappedValue = id
				}
			}
		} else {
			accordionContext?.toggle(AnyHashable(id))
		}
	}

	public var body: some View {
		let hPad: CGFloat = size == .normal ? 10 : 8
		let vPad: CGFloat = size == .normal ? 8 : 6

		VStack(alignment: .leading, spacing: 0) {
			Button(action: toggle) {
				HStack(spacing: 6) {
					Image(systemName: "chevron.right")
						.font(.system(size: size == .normal ? 9 : 8, weight: .bold))
						.foregroundColor(isOpen ? .accentColor : .secondary.opacity(0.75))
						.rotationEffect(.degrees(isOpen ? 90 : 0))
						.frame(width: 10)

					if let systemImage {
						Image(systemName: systemImage)
							.font(.system(size: size == .normal ? 11 : 10, weight: .medium))
							.foregroundColor(isOpen ? .accentColor : .secondary)
					}

					Text(title)
						.font(size == .normal ? .subheadline.bold() : .caption2.bold())
						.foregroundColor(isOpen ? .primary : .secondary)
						.lineLimit(1)

					Spacer(minLength: 4)

					if let badge, !badge.isEmpty {
						Text(badge)
							.font(.system(size: 9, weight: .semibold))
							.foregroundColor(badgeHighlighted ? .accentColor : .secondary)
							.padding(.horizontal, 6)
							.padding(.vertical, 2)
							.background(
								Capsule()
									.fill(badgeHighlighted ? Color.accentColor.opacity(0.16) : Color.secondary.opacity(0.12))
							)
							.lineLimit(1)
					}
				}
				.padding(.horizontal, hPad)
				.padding(.vertical, vPad)
				.background(isOpen ? Color.accentColor.opacity(0.06) : Color.clear)
				.contentShape(Rectangle())
			}
			.buttonStyle(.plain)

			if isOpen {
				Divider()
				VStack(alignment: .leading, spacing: size == .normal ? 8 : 6) {
					content()
				}
				.padding(.horizontal, hPad)
				.padding(.vertical, vPad)
				.transition(.opacity)
			}
		}
		.clipShape(RoundedRectangle(cornerRadius: 6))
		.overlay(
			RoundedRectangle(cornerRadius: 6)
				.stroke(isOpen ? Color.accentColor.opacity(0.32) : Color.secondary.opacity(0.2), lineWidth: 1)
		)
	}
}
