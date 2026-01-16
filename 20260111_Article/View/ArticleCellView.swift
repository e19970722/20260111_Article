//
//  ArticleCellView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleCellView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    
    var id: String
    var namespace: Namespace.ID
    
    var body: some View {
        VStack(spacing: 16) {
            Text("123")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            AttachmentView(namespace: namespace, id: id)
                .onTapGesture {
                    withAnimation(.easeInOut) {
                        articleVM.fullScreenID = id
                    }
                }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 20)
    }
}

#Preview {
    @Namespace var animationNamespace
    ArticleCellView(id: "", namespace: animationNamespace)
        .environmentObject(ArticleViewModel())
}
