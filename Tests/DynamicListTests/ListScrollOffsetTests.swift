//
//  Copyright © 2026 Jesús Alfredo Hernández Alarcón. All rights reserved.
//

@testable import DynamicList
import CoreGraphics
import Testing

@Suite("ListScrollOffset Tests")
struct ListScrollOffsetTests {
	@Test("IsAwayFromTop is false at rest with no inset")
	func isAwayFromTop_isFalseAtRestWithNoInset() {
		let sut = ListScrollOffset(offsetY: 0, topInset: 0)

		#expect(!sut.isAwayFromTop)
	}

	@Test("IsAwayFromTop is false at rest with a top inset", arguments: [0, 100, 150] as [CGFloat])
	func isAwayFromTop_isFalseAtRestWithTopInset(topInset: CGFloat) {
		let sut = ListScrollOffset(offsetY: -topInset, topInset: topInset)

		#expect(!sut.isAwayFromTop)
	}

	@Test("IsAwayFromTop is false when pulled down past the top", arguments: [0, 100, 150] as [CGFloat])
	func isAwayFromTop_isFalseWhenPulledDownPastTheTop(topInset: CGFloat) {
		let sut = ListScrollOffset(offsetY: -topInset - 80, topInset: topInset)

		#expect(!sut.isAwayFromTop)
	}

	@Test("IsAwayFromTop is false when scrolled less than the margin", arguments: [0, 100, 150] as [CGFloat])
	func isAwayFromTop_isFalseWhenScrolledLessThanTheMargin(topInset: CGFloat) {
		let sut = ListScrollOffset(offsetY: -topInset + ListScrollOffset.topMargin - 1, topInset: topInset)

		#expect(!sut.isAwayFromTop)
	}

	@Test("IsAwayFromTop is false when scrolled exactly the margin", arguments: [0, 100, 150] as [CGFloat])
	func isAwayFromTop_isFalseWhenScrolledExactlyTheMargin(topInset: CGFloat) {
		let sut = ListScrollOffset(offsetY: -topInset + ListScrollOffset.topMargin, topInset: topInset)

		#expect(!sut.isAwayFromTop)
	}

	@Test("IsAwayFromTop is true when scrolled just over the margin", arguments: [0, 100, 150] as [CGFloat])
	func isAwayFromTop_isTrueWhenScrolledJustOverTheMargin(topInset: CGFloat) {
		let sut = ListScrollOffset(offsetY: -topInset + ListScrollOffset.topMargin + 1, topInset: topInset)

		#expect(sut.isAwayFromTop)
	}
}
