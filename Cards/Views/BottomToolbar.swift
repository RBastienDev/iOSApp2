//
//  BottomToolbar.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

// 1. This block designs what an individual button looks like
struct ToolbarButton: View {
		let modal: ToolbarSelection
		
		// A quick dictionary catalog pairing each selection choice with a Title and an SF Symbol icon name.
		private let modalButton: [ToolbarSelection: (text: String, imageName: String)] = [
				.photoModal: ("Photos", "photo"),
				.frameModal: ("Frames", "square.on.circle"),
				.stickerModal: ("Stickers", "heart.circle"),
				.textModal: ("Text", "textformat")
		]
		
		var body: some View {
				// If Xcode successfully looks up our option in the catalog above, draw it!
				if let text = modalButton[modal]?.text,
					 let imageName = modalButton[modal]?.imageName {
						VStack {
								Image(systemName: imageName)
										.font(.largeTitle)
								Text(text)
										.font(.caption)
						}
						.padding(.top)
				}
		}
}

// 2. This block arranges all four buttons side-by-side in a horizontal row
struct BottomToolbar: View {
		// A live two-way link to send our click selection back to SingleCardView
		@Binding var modal: ToolbarSelection?
		
		var body: some View {
				HStack {
						// Loop through all 4 cases we defined in our Enum file automatically!
						ForEach(ToolbarSelection.allCases) { selection in
								Button {
										// Action: When clicked, set the active menu to whatever button this is
										modal = selection
								} label: {
										ToolbarButton(modal: selection)
								}
						}
				}
		}
}

// Fixed preview container so your Xcode canvas stops complaining
#Preview {
		BottomToolbar(modal: .constant(.stickerModal))
}
