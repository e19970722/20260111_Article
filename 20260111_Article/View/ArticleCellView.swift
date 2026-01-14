//
//  ArticleCellView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleCellView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    
    @State private var attachFullScreen: Bool = false
    
    var id: String
    
    var body: some View {
        VStack(spacing: 16) {
            Text("123")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            AttachmentView(isFullScreen: $attachFullScreen, id: id)
                .onTapGesture {
                    withAnimation(.easeInOut)
                    {
                        articleVM.fullScreenID = id
                    }
                }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 20)
    }
}

#Preview {
    ArticleCellView(id: "")
        .environmentObject(ArticleViewModel())
}
