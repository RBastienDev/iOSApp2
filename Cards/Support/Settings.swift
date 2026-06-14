//
//  Settings.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

// A locked-down master booklet containing universal size guidelines for the app.
enum Settings {
		static let cardSize = CGSize(width: 1300, height: 2000)
		static let thumbnailSize = CGSize(width: 150, height: 250)
		static let defaultElementSize = CGSize(width: 250, height: 180)
		static let borderColor: Color = .blue
		static let borderWidth: CGFloat = 5
}
