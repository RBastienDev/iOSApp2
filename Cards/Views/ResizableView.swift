//
//  ResizableView.swift
//  Cards
//
//  Created by Robert Bastien on 2026-06-14.
//

import SwiftUI

// A custom modifier frame that can slide over ANY user view to give it drag/drop/pinch powers.
struct ResizableView: ViewModifier {
		@Binding var transform: Transform // Live linked to the parent data element
		
		@State private var previousOffset: CGSize = .zero
		@State private var previousRotation: Angle = .zero
		@State private var scale: CGFloat = 1.0
		
		// 1. DRAG GESTURE (One Finger Movement)
		var dragGesture: some Gesture {
				DragGesture()
						.onChanged { value in
								transform.offset = value.translation + previousOffset
						}
						.onEnded { _ in
								previousOffset = transform.offset
						}
		}
		
		// 2. ROTATION GESTURE (Two Finger Twisting)
		var rotationGesture: some Gesture {
				RotationGesture()
						.onChanged { rotation in
								transform.rotation += rotation - previousRotation
								previousRotation = rotation
						}
						.onEnded { _ in
								previousRotation = .zero
						}
		}
		
		// 3. SCALE GESTURE (Two Finger Pinching to Zoom)
		var scaleGesture: some Gesture {
				MagnificationGesture()
						.onChanged { scale in
								self.scale = scale
						}
						.onEnded { scale in
								transform.size.width *= scale
								transform.size.height *= scale
								self.scale = 1.0
						}
		}
		
		func body(content: Content) -> some View {
				content
						.frame(width: transform.size.width, height: transform.size.height)
						.scaleEffect(scale)
						.rotationEffect(transform.rotation)
						.offset(transform.offset)
						.gesture(SimultaneousGesture(rotationGesture, scaleGesture))
						.gesture(dragGesture)
						.onAppear {
								previousOffset = transform.offset
						}
		}
}

extension View {
		func resizableView(transform: Binding<Transform>) -> some View {
				modifier(ResizableView(transform: transform))
		}
}

#Preview {
		@Previewable @State var transform = Transform()
		RoundedRectangle(cornerRadius: 30)
				.foregroundStyle(.blue)
				.resizableView(transform: $transform)
}
