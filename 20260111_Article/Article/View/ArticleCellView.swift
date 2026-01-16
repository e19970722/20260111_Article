//
//  ArticleCellView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleCellView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    @EnvironmentObject private var attachVM: AttachmentViewModel
    
    var article: Article
    var namespace: Namespace.ID
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("123")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack {
                    ForEach(article.attachments, id: \.id) { attachment in
                        AttachmentView(namespace: namespace, attachment: attachment)
                            .onTapGesture {
                                withAnimation(.easeInOut) {
                                    articleVM.isFullScreen = true
                                    attachVM.attachments = article.attachments
                                    attachVM.selectedID = attachment.id
                                }
                            }
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 20)
    }
}

#Preview {
    @Namespace var animationNamespace
    ArticleCellView(article: ArticleViewModel().articles.first!,
                    namespace: animationNamespace)
        .environmentObject(ArticleViewModel())
}
