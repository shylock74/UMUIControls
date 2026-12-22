import Testing
import SwiftUI
@testable import UMUIControls

@Suite struct UMUIProminentFillTests {
    @Test(arguments: [Color.white, .yellow, .orange, .green, .blue, .purple, .black,
                      Color(.sRGB, red: 0.35, green: 0.75, blue: 1, opacity: 0.4)])
    func whiteTextIsReadableInEveryState(color: Color) {
        for shade in [1.0, 0.88, 0.76] {
            #expect(color.umFillForWhiteText(shade: shade).umContrastWithWhite >= 4.49)
        }
    }

    @Test func aDarkEnoughColorIsUnchanged() {
        let dark = Color(.sRGB, red: 0.1, green: 0.2, blue: 0.5, opacity: 1)
        #expect(abs(dark.umFillForWhiteText().umContrastWithWhite - dark.umContrastWithWhite) < 0.01)
    }
}
