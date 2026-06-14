//
//  ElementContextMenu.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

struct ElementContextMenu: ViewModifier {
		@Binding var card: Card
		@Binding var element: CardElement
		
		func body(content: Content) -> some View {
				content
						.contextMenu {
								// Option 1: Copy Element To Clipboard
								Button {
										if let textElement = element as? TextElement {
												UIPasteboard.general.string = textElement.text
										} else if let imageElement = element as? ImageElement, let image = imageElement.uiImage {
												UIPasteboard.general.image = image
										}
								} label: {
										Label("Copy", systemImage: "doc.on.doc")
								}
								
								// Option 2: Remove Element From Canvas permanently
								Button(role: .destructive) {
										card.remove(element)
								} label: {
										Label("Delete", systemImage: "trash")
								}
						}
		}
}

extension View {
		func elementContextMenu(card: Binding<Card>, element: Binding<CardElement>) -> some View {
				modifier(ElementContextMenu(card: card, element: element))
		}
}
