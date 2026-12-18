//
//  Copyright © 2026 Jesús Alfredo Hernández Alarcón. All rights reserved.
//

import CoreGraphics

struct ListScrollOffset {
	static let topMargin: CGFloat = 100

	let offsetY: CGFloat
	let topInset: CGFloat

	var isAwayFromTop: Bool {
		offsetY + topInset > Self.topMargin
	}
}
