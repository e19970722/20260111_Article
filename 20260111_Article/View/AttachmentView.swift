//
//  AttachmentView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct AttachmentView: View {
    
    @Binding var isFullScreen: Bool
        
    var body: some View {
        Image(.test)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: 100, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .scaleEffect(isFullScreen ? 2 : 1)
            .opacity(isFullScreen ? 0 : 1)
            .onTapGesture {
                withAnimation(.easeInOut)
                {
                    isFullScreen.toggle()
                }
            }
    }
}

#Preview {
    AttachmentView(isFullScreen: .constant(false))
}
