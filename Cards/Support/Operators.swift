//
//  Operators.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

// Overloading the plus (+) sign so Xcode automatically knows how to add two CGSizes together.
func + (left: CGSize, right: CGSize) -> CGSize {
		CGSize(
				width: left.width + right.width,
				height: left.height + right.height
		)
}
