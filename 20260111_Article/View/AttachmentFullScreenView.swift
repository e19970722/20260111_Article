//
//  AttachmentFullScreenView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct AttachmentFullScreenView: View {
    
    @Binding var isFullScreen: Bool
    @State var currentAmount: CGFloat = 0
    
    var body: some View {
        ZStack {
            Color.black
            
            Image(.test)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .scaleEffect(1 + currentAmount)
                .gesture(
                    MagnificationGesture()
                        .onChanged { value in
                            currentAmount = value - 1
                        }
                        .onEnded { value in
                            withAnimation(.spring) {
                                currentAmount = 0

                            }
                        }
                )
        }
        .ignoresSafeArea()
        .scaleEffect(isFullScreen ? 1 : 2)
        .opacity(isFullScreen ? 1 : 0)
        .onTapGesture {
            withAnimation(.easeInOut)
            {
                isFullScreen.toggle()
            }
        }
    }
}

#Preview {
    AttachmentFullScreenView(isFullScreen: .constant(true))
}
