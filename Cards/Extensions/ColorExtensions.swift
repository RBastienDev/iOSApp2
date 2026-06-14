//
//  ColorExtensions.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

extension Color {
		static let colors: [Color] = [.green, .red, .blue, .gray, .yellow, .pink, .orange, .purple]
		
		static func random() -> Color {
				colors.randomElement() ?? .black
		}
}
