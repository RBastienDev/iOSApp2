//
//  CardsApp.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

@main
struct CardsApp: App {
		// 1. This creates the live database instance when the app boots
		@StateObject var store = CardStore(defaultData: true) // 📍 Double check: make sure this says 'true'!
		
		var body: some Scene {
				WindowGroup {
						CardsListView()
								// 2. This injects our database instance into the app's environment wiring
								.environmentObject(store) // 📍 CRITICAL FIX: Make sure this line is present!
				}
		}
}
