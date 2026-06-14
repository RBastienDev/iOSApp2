//
//  SingleCardView.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//
import SwiftUI
import PhotosUI

struct SingleCardView: View {
		@Environment(\.dismiss) var dismiss
		@Binding var card: Card
		@State private var currentModal: ToolbarSelection? = nil
		@State private var stickerImage: UIImage? = nil
		
		// Tracks selections inside our native photos selector sheet array
		@State private var selectedItems: [PhotosPickerItem] = []
		
		var body: some View {
				NavigationStack {
						VStack(spacing: 0) {
								// Live Mission Clue Target Header Banner
								VStack(alignment: .leading, spacing: 4) {
										Text(card.businessName.uppercased())
												.font(.caption)
												.fontWeight(.bold)
												.foregroundStyle(.secondary)
										Text(card.clueText)
												.font(.body)
												.fontWeight(.medium)
								}
								.padding()
								.frame(maxWidth: .infinity, alignment: .leading)
								.background(.background)
								
								Divider() // A clean line separating the clue text from the canvas
								
								// Interactive Editing Canvas Staging Area
								CardDetailView(card: $card)
						}
						.toolbar {
								ToolbarItem(placement: .topBarTrailing) {
										headerActionMenu
								}
								ToolbarItem(placement: .bottomBar) {
										bottomNavigationTray
								}
						}
						.sheet(item: $currentModal) { item in
								switch item {
								case .stickerModal:
										StickerModal(stickerImage: $stickerImage)
												.onDisappear {
														if let selectedImage = stickerImage {
																card.addElement(uiImage: selectedImage)
														}
														stickerImage = nil
												}
								default:
										Text("Selection Screen Placeholder")
												.font(.headline)
												.padding()
								}
						}
				}
		}
		
		// 📍 FIXED: The missing Top Right Header layout component
		var headerActionMenu: some View {
				HStack(spacing: 15) {
						Menu {
								Button {
										pasteFromClipboard()
								} label: {
										Label("Paste", systemImage: "doc.on.clipboard")
								}
								.disabled(!UIPasteboard.general.hasImages && !UIPasteboard.general.hasStrings)
						} label: {
								Image(systemName: "ellipsis.circle")
										.font(.title3)
						}
						
						Button("Done") { dismiss() }
								.fontWeight(.bold)
				}
		}
		
		// 📍 FIXED: The missing Bottom Tray Navigation Menu layout component
		var bottomNavigationTray: some View {
				HStack {
						ForEach(ToolbarSelection.allCases) { selection in
								if selection == .photoModal {
										PhotosPicker(selection: $selectedItems, matching: .images) {
												ToolbarButton(modal: .photoModal)
										}
										.onChange(of: selectedItems) { _, items in
												unpackSelectedPhotos(items)
										}
								} else {
										Button {
												currentModal = selection
										} label: {
												ToolbarButton(modal: selection)
										}
								}
						}
				}
		}
		
		// BACKGROUND PROCESSOR: Unpacks picked asset data streams in the background
		func unpackSelectedPhotos(_ items: [PhotosPickerItem]) {
				for item in items {
						item.loadTransferable(type: Data.self) { result in
								switch result {
								case .success(let data):
										if let data = data, let image = UIImage(data: data) {
												Task {
														await MainActor.run {
																card.addElement(uiImage: image)
														}
												}
										}
								case .failure(let error):
										print("Data transfer tunnel failed completely: \(error)")
								}
						}
				}
				selectedItems = []
		}
		
		// CLIPBOARD PROCESSOR: Handles platform context clipboard inserts
		func pasteFromClipboard() {
				if UIPasteboard.general.hasImages, let images = UIPasteboard.general.images {
						for image in images {
								card.addElement(uiImage: image)
						}
				} else if UIPasteboard.general.hasStrings, let strings = UIPasteboard.general.strings {
						for text in strings {
								card.addElement(text: TextElement(text: text))
						}
				}
		}
}

#Preview {
		@Previewable @State var card = Card(
				businessName: "Mama's Italian Bistro",
				clueText: "Look behind the vintage neon pizza sign in the window.",
				backgroundColor: .red
		)
		SingleCardView(card: $card)
				.environmentObject(CardStore(defaultData: true))
}
