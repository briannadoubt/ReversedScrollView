import ReversedScrollView
import SwiftUI
import XCTest

#if os(macOS)
import AppKit
#endif

final class ReversedScrollViewTests: XCTestCase {
    func testVerticalScrollViewAcceptsMultipleContentViews() async {
        await MainActor.run {
            smokeTest {
                ReversedScrollView {
                    Text("First")
                    Text("Second")
                }
            }
        }
    }

    func testHorizontalScrollViewAcceptsCustomOptions() async {
        await MainActor.run {
            smokeTest {
                ReversedScrollView(.horizontal, showsIndicator: true, leadingSpace: 24) {
                    Text("First")
                    Text("Second")
                }
            }
        }
    }

    @MainActor
    private func smokeTest<V: View>(@ViewBuilder content: () -> V) {
        #if os(macOS)
        let host = NSHostingView(rootView: content().frame(width: 240, height: 180))
        host.frame = NSRect(x: 0, y: 0, width: 240, height: 180)
        host.layoutSubtreeIfNeeded()
        XCTAssertEqual(host.fittingSize, NSSize(width: 240, height: 180))
        #else
        _ = content().body
        #endif
    }
}
