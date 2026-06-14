//
//  CardElementView.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

struct ImageElementView: View {
		let element: ImageElement

		var body: some View {
				element.image
						.resizable()
						.aspectRatio(contentMode: .fit)
		}
}

struct TextElementView: View {
		let element: TextElement

		var body: some View {
				if !element.text.isEmpty {
						Text(element.text)
								.font(.custom(element.textFont, size: 500)) // Changed to a massive base size
								.foregroundStyle(element.textColor)
								.scalableText() // 📍 This will now work perfectly!
				}
		}
}

struct CardElementView: View {
		let element: CardElement

		var body: some View {
				if let imageElement = element as? ImageElement {
						ImageElementView(element: imageElement)
				}
				if let textElement = element as? TextElement {
						TextElementView(element: textElement)
				}
		}
}

// ==========================================
// 📍 ADDED CODE BELOW: The Missing Text Extension
// ==========================================

struct ScalableTextModifier: ViewModifier {
		func body(content: Content) -> some View {
				content
						.minimumScaleFactor(0.01) // Lets the text shrink down as small as needed to fit
						.lineLimit(1)             // Keeps the text on a single line instead of wrapping
		}
}

extension View {
		// This creates the shortcut nickname '.scalableText()' so your text view can call it!
		func scalableText() -> some View {
				modifier(ScalableTextModifier())
		}
}

#Preview {
		CardElementView(element: TextElement(text: "Preview"))
}
