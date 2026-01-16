//
//  ArticleListView.swift
//  20260111_Article
//
//  Created by Yen Lin on 2026/1/11.
//

import SwiftUI

struct ArticleListView: View {
    
    @EnvironmentObject private var articleVM: ArticleViewModel
    var namespace: Namespace.ID
    
    var body: some View {
        LazyVStack {
            ForEach(articleVM.articles, id: \.id) { article in
                ArticleCellView(article: article, namespace: namespace)
                    .environmentObject(articleVM)
            }
        }
    }
}

#Preview {
    @Namespace var animationNamespace
    ArticleListView(namespace: animationNamespace)
        .environmentObject(ArticleViewModel())
}
