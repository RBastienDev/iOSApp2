//
//  CardDetailView.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//
import SwiftUI

struct CardDetailView: View {
		@EnvironmentObject var store: CardStore
		@Binding var card: Card

		var body: some View {
				ZStack {
						card.backgroundColor
						
						ForEach($card.elements, id: \.id) { $element in
								CardElementView(element: element)
										// 📍 Option 1: Enables Context Popups (Must be placed before gestures!)
										.elementContextMenu(card: $card, element: $element)
										.resizableView(transform: $element.transform)
										.frame(
												width: element.transform.size.width,
												height: element.transform.size.height
										)
						}
				}
				// 📍 Option 2: Actively listens for external application drag drops landing on our canvas box
				.dropDestination(for: CustomTransfer.self) { items, location in
						Task {
								await MainActor.run {
										card.addElements(from: items)
								}
						}
						return !items.isEmpty
				}
		}
}

#Preview {
		@Previewable @State var card = Card(
				businessName: "Preview Business",
				clueText: "Example clue text for the canvas preview.",
				backgroundColor: .purple
		)
		CardDetailView(card: $card)
				.environmentObject(CardStore(defaultData: true))
}
