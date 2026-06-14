//
//  CardListView.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//
import SwiftUI

struct CardsListView: View {
		@EnvironmentObject var store: CardStore
		@State private var selectedCard: Card?
		
		var body: some View {
				NavigationStack {
						VStack(spacing: 0) {
								// 📍 GAME SCOREBOARD BANNER PANEL
								VStack(spacing: 6) {
										Text("📍 CITY SCAVENGER HUNT")
												.font(.caption)
												.fontWeight(.black)
												.tracking(2)
												.foregroundStyle(.secondary)
										
										Text(store.rewardStatus)
												.font(.subheadline)
												.fontWeight(.semibold)
												.multilineTextAlignment(.center)
												.padding(.horizontal)
								}
								.padding()
								.frame(maxWidth: .infinity)
								.background(.ultraThinMaterial)
								
								// Scrolling Clue Hub Card Rows
								ScrollView(showsIndicators: false) {
										VStack(spacing: 12) {
												ForEach(store.cards) { card in
														CardThumbnail(card: card)
																.onTapGesture {
																		selectedCard = card
																}
												}
										}
										.padding(.top)
								}
						}
						.navigationTitle("Local Businesses")
						.fullScreenCover(item: $selectedCard) { card in
								if let index = store.index(for: card) {
										SingleCardView(card: $store.cards[index])
								} else {
										fatalError("Unable to locate selected card")
								}
						}
				}
		}
}

#Preview {
		CardsListView()
				.environmentObject(CardStore(defaultData: true))
}
