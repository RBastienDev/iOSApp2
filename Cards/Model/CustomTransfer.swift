//
//  CustomTransfer.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI
internal import UniformTypeIdentifiers

// This structure interprets incoming data drops from foreign third-party apps
struct CustomTransfer: Transferable {
		var image: UIImage?
		var text: String?
		
		// Universal Blueprint mapping rule configurations
		public static var transferRepresentation: some TransferRepresentation {
				// Rule A: If incoming bytes are tagged as a graphic asset, convert to UIImage
				DataRepresentation(importedContentType: .image) { data in
						let image = UIImage(data: data) ?? UIImage(resource: .error)
						return CustomTransfer(image: image)
				}
				
				// Rule B: If incoming bytes are text, interpret them as an HTML formatting string
				DataRepresentation(importedContentType: .text) { data in
						let docType = NSAttributedString.DocumentType.html
						let encoding = String.Encoding.utf8.rawValue
						
						guard let attributedText = try? NSAttributedString(
								data: data,
								options: [.documentType: docType, .characterEncoding: encoding],
								documentAttributes: nil
						) else {
								return CustomTransfer(text: nil)
						}
						return CustomTransfer(text: attributedText.string)
				}
		}
}
