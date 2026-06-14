//
//  CardStore.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI
import Combine

class CardStore: ObservableObject {
		@Published var cards: [Card] = []
		
		// 📍 ASSIGNMENT CALCULATOR: Computes the user's found scores and claims rewards
		var totalItemsFound: Int {
				cards.filter { $0.isFound }.count
		}
		
		var rewardStatus: String {
				let count = totalItemsFound
				
				if count == 10 {
						return "🎉 20% Discount Code unlocked! + Entered into the $5,000 Grand Prize Draw!"
				} else if count >= 7 {
						return "🎟️ 20% Discount Code unlocked!"
				} else if count >= 5 {
						return "🎫 10% Discount Code unlocked! (Find \(7 - count) more for 20%)"
				} else {
						return "🔍 Found: \(count)/10 items. (Find \(5 - count) more to unlock your first reward tier!)"
				}
		}
		
		init(defaultData: Bool = false) {
				if defaultData {
						// 📍 ASSIGNMENT REQUIREMENT: Populating exactly 10 unique business hunt items
						self.cards = [
								Card(businessName: "Mama's Italian Bistro", clueText: "Look behind the vintage neon pizza sign in the window.", backgroundColor: .red),
								Card(businessName: "Retro Arcade Movie Theatre", clueText: "Check the top coin return slot of the classic Pac-Man machine.", backgroundColor: .purple),
								Card(businessName: "The Leafy Vine Bookstore", clueText: "Hidden inside the hollowed-out dictionary on the bottom shelf.", backgroundColor: .green),
								Card(businessName: "Downtown Coffee Grind", clueText: "Tucked behind the barista's trophy on the main spice rack.", backgroundColor: .orange),
								Card(businessName: "Sweet Treats Bakery", clueText: "Underneath the display tray of the oversized display cupcake.", backgroundColor: .pink),
								Card(businessName: "Apex Fitness Gym", clueText: "Stuck to the back of the 100lb dumbbell iron rack station.", backgroundColor: .blue),
								Card(businessName: "Javabean record Emporium", clueText: "In the 'Local Artists' vinyl bin behind the brightest cover art.", backgroundColor: .teal),
								Card(businessName: "Grand Central Flower Co.", clueText: "Buried near the base of the giant artificial palm tree decoration.", backgroundColor: .mint),
								Card(businessName: "The Local Comic Vault", clueText: "Peeking out from behind the life-sized superhero statue cape.", backgroundColor: .indigo),
								Card(businessName: "Shutter Speed Camera Shop", clueText: "Displayed inside the lens hood of the antique accordion camera.", backgroundColor: .cyan)
						]
				}
		}
		
		func index(for card: Card) -> Int? {
				cards.firstIndex { $0.id == card.id }
		}
}
