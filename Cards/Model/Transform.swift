//
//  Transform.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

// This structure holds the physical location, size, and rotation angle of an item on screen.
struct Transform {
		var size = CGSize(width: 250, height: 180)
		var rotation: Angle = .zero
		var offset: CGSize = .zero
}
