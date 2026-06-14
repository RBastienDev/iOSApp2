//
//  Card.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

struct Card: Identifiable {
		let id = UUID()
		var businessName: String       // e.g., "The Corner Bookstore"
		var clueText: String           // e.g., "Find the golden bookmark near the fiction aisle."
		var backgroundColor: Color = .yellow
		var elements: [CardElement] = []
		
		// 📍 ASSIGNMENT TRACKER: Keeps tabs on whether this specific location has been checked off
		var isFound: Bool {
				// If the elements array contains at least one imported photo, the item is officially found!
				return elements.contains { $0 is ImageElement }
		}
		
		// Appends an uploaded proof photo
		mutating func addElement(uiImage: UIImage) {
				let element = ImageElement(uiImage: uiImage)
				elements.append(element)
		}
		
		// Appends a text sticker note
		mutating func addElement(text: TextElement) {
				elements.append(text)
		}
		
		mutating func addElements(from transfer: [CustomTransfer]) {
				for element in transfer {
						if let text = element.text {
								addElement(text: TextElement(text: text))
						} else if let image = element.image {
								addElement(uiImage: image)
						}
				}
		}
		
		mutating func remove(_ element: CardElement) {
				if let index = element.index(in: elements) {
						elements.remove(at: index)
				}
		}
}
