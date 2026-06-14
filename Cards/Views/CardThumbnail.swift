//
//  CardThumbnail.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

struct CardThumbnail: View {
		let card: Card
		
		var body: some View {
				ZStack {
						// Background Card Template Base
						RoundedRectangle(cornerRadius: 20)
								.foregroundStyle(card.backgroundColor)
								.shadow(radius: 5)
						
						// Business Details Overlay
						VStack(alignment: .leading, spacing: 8) {
								HStack {
										Text(card.businessName)
												.font(.headline)
												.fontWeight(.bold)
												.foregroundStyle(.white)
										
										Spacer()
										
										// 📍 Displays a checkmark badge the moment a proof photo is dropped in
										Image(systemName: card.isFound ? "checkmark.circle.fill" : "circle")
												.font(.title2)
												.foregroundStyle(card.isFound ? .black : .white.opacity(0.6))
								}
								
								Text(card.clueText)
										.font(.caption)
										.lineLimit(2)
										.foregroundStyle(.white.opacity(0.9))
						}
						.padding()
				}
				.frame(
						width: Settings.thumbnailSize.width * 2.2, // Widened slightly to elegantly fit text layouts
						height: Settings.thumbnailSize.height * 0.6
				)
				.padding(.vertical, 4)
		}
}

#Preview {
		CardThumbnail(card: Card(
				businessName: "Test Business",
				clueText: "This is a test clue to fix the preview.",
				backgroundColor: .blue
		))
}
