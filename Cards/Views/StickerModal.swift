//
//  StickerModal.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

struct StickerModal: View {
		@Environment(\.dismiss) var dismiss
		@Binding var stickerImage: UIImage?
		@State private var stickerNames: [String] = []
		
		let columns = [
				GridItem(.adaptive(minimum: 120), spacing: 10)
		]
		
		var body: some View {
				ScrollView {
						LazyVGrid(columns: columns) {
								ForEach(stickerNames, id: \.self) { sticker in
										Image(uiImage: image(from: sticker))
												.resizable()
												.aspectRatio(contentMode: .fit)
												.onTapGesture {
														stickerImage = image(from: sticker)
														dismiss()
												}
								}
						}
						.padding()
				}
				.onAppear {
						stickerNames = Self.loadStickers()
				}
		}
		
		func image(from path: String) -> UIImage {
				return UIImage(named: path) ?? UIImage(resource: .error)
		}
		
		static func loadStickers() -> [String] {
				var themes: [URL] = []
				var stickerNames: [String] = []
				let fileManager = FileManager.default
				
				if let resourcePath = Bundle.main.resourcePath {
						let stickersPath = resourcePath + "/Stickers"
						if let enumerator = fileManager.enumerator(
								at: URL(fileURLWithPath: stickersPath),
								includingPropertiesForKeys: nil,
								options: [.skipsSubdirectoryDescendants, .skipsHiddenFiles]
						) {
								for case let url as URL in enumerator where url.hasDirectoryPath {
										themes.append(url)
								}
						}
				}
				
				for theme in themes {
						if let files = try? fileManager.contentsOfDirectory(atPath: theme.path) {
								for file in files {
										stickerNames.append(theme.path + "/" + file)
								}
						}
				}
				return stickerNames
		}
}

#Preview {
		StickerModal(stickerImage: .constant(UIImage()))
}
