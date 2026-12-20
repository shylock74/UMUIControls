//
//  UMUIRangeBar.swift
//  UMUIControls
//
//  A compact In / Out bar: set the start and end of a range at the playhead
//

import SwiftUI

/// One-line bar that shows the In and Out points of a range and sets them at the playhead.
///
/// The control is stateless and knows nothing about time formats: the host passes the texts
/// already formatted and does the work in `onSetIn` / `onSetOut`.
///
/// ```swift
/// UMUIRangeBar(inText: "00:00:12:05",
///              outText: "00:01:40:00",
///              durationText: "00:01:27:20",
///              onSetIn: { setIn() },
///              onSetOut: { setOut() },
///              onReset: { resetRange() })
/// ```
@available(macOS 11.0, *)
public struct UMUIRangeBar: View {
    /// The In point, already formatted.
    public let inText: String

    /// The Out point, already formatted.
    public let outText: String

    /// Optional length of the range, shown in the middle.
    public let durationText: String?

    /// Called by the In button.
    public let onSetIn: () -> Void

    /// Called by the Out button.
    public let onSetOut: () -> Void

    /// Optional: when set, a reset button appears (restores the full range).
    public let onReset: (() -> Void)?

    public init(
        inText: String,
        outText: String,
        durationText: String? = nil,
        onSetIn: @escaping () -> Void,
        onSetOut: @escaping () -> Void,
        onReset: (() -> Void)? = nil
    ) {
        self.inText = inText
        self.outText = outText
        self.durationText = durationText
        self.onSetIn = onSetIn
        self.onSetOut = onSetOut
        self.onReset = onReset
    }

    public var body: some View {
        HStack(spacing: 6) {
            UMUIIconButton("arrow.left.to.line", help: "Set In point at the playhead", action: onSetIn)
            timecode(inText)
            Spacer(minLength: 4)
            if let durationText = durationText {
                Text(durationText)
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(.secondary)
                    .help("Range length")
                Spacer(minLength: 4)
            }
            timecode(outText)
            UMUIIconButton("arrow.right.to.line", help: "Set Out point at the playhead", action: onSetOut)
            if let onReset = onReset {
                UMUIIconButton("arrow.counterclockwise", help: "Use the whole video", action: onReset)
            }
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 3)
        .background(
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.primary.opacity(0.05))
        )
    }

    private func timecode(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 11, weight: .medium, design: .monospaced))
            .lineLimit(1)
    }
}

#if DEBUG
@available(macOS 11.0, *)
struct UMUIRangeBar_Previews: PreviewProvider {
    static var previews: some View {
        UMUIRangeBar(inText: "00:00:12:05",
                     outText: "00:01:40:00",
                     durationText: "00:01:27:20",
                     onSetIn: {},
                     onSetOut: {},
                     onReset: {})
            .frame(width: 420)
            .padding()
    }
}
#endif
