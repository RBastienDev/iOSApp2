//
//  ToolbarSelection.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import Foundation

enum ToolbarSelection: CaseIterable, Identifiable {
	case photoModal
	case frameModal
	case stickerModal
	case textModal
	
	var id: Int {
					hashValue
			}
	}
